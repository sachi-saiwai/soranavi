import 'dart:math';

import '../data/dummy_courses.dart';
import '../models/course_plan.dart';
import '../models/search_condition.dart';
import '../models/spot_plan.dart';
import '../models/travel_leg.dart';
import 'outfit_advice_service.dart';

class CoursePair {
  const CoursePair({required this.sunny, required this.rainy});

  final CoursePlan sunny;
  final CoursePlan rainy;
}

class CourseService {
  CourseService({OutfitAdviceService? outfit})
      : _outfit = outfit ?? const OutfitAdviceService();

  final OutfitAdviceService _outfit;

  /// Picks one sunny and one rainy course per spec 13.1.
  CoursePair pickCourses(SearchCondition condition) {
    final pool = kDummyCourses.where((c) => c.area == condition.area).toList();
    final filtered = pool.where((c) => _matches(c, condition)).toList();
    final sunnyPool =
        filtered.where((c) => c.weatherType == 'sunny').toList();
    final rainyPool =
        filtered.where((c) => c.weatherType == 'rainy').toList();

    final sunnyPick = sunnyPool.isNotEmpty
        ? sunnyPool.first
        : pool.firstWhere(
            (c) => c.weatherType == 'sunny',
            orElse: () => pool.first,
          );
    final rainyPick = rainyPool.isNotEmpty
        ? rainyPool.first
        : pool.firstWhere(
            (c) => c.weatherType == 'rainy',
            orElse: () => pool.last,
          );

    return CoursePair(
      sunny: _toPlan(sunnyPick, condition, isSunnyCourse: true),
      rainy: _toPlan(rainyPick, condition, isSunnyCourse: false),
    );
  }

  CoursePlan? findById(String id) {
    DummyCourseRecord? raw;
    for (final c in kDummyCourses) {
      if (c.id == id) {
        raw = c;
        break;
      }
    }
    if (raw == null) return null;
    return _toPlan(
      raw,
      const SearchCondition(
        purposes: [],
        interests: [],
        area: '',
        date: '',
        departure: '',
        budget: 999999,
      ),
      isSunnyCourse: raw.weatherType == 'sunny',
    );
  }

  bool _matches(DummyCourseRecord c, SearchCondition s) {
    if (c.estimatedBudget > s.budget) return false;
    final purposeOk =
        s.purposes.isEmpty || s.purposes.any(c.purposes.contains);
    final interestOk =
        s.interests.isEmpty || s.interests.any(c.interests.contains);
    return purposeOk && interestOk;
  }

  CoursePlan _toPlan(
    DummyCourseRecord raw,
    SearchCondition condition, {
    required bool isSunnyCourse,
  }) {
    final totalStay = raw.spots.fold<int>(0, (a, b) => a + b.stayMinutes);
    final spotCount = raw.spots.length;
    final avgPrecip = raw.spots.isEmpty
        ? 0.0
        : raw.spots
                .map((s) => s.weather.precipitationChance)
                .reduce((a, b) => a + b) /
            raw.spots.length;
    final minTemp = raw.spots
        .map((s) => s.weather.temperature)
        .reduce((a, b) => a < b ? a : b);

    final spots = raw.spots
        .map(
          (s) => SpotPlan(
            name: s.name,
            stayMinutes: s.stayMinutes,
            weather: s.weather,
            outfitAdvice: _outfit.forSpot(
              s.weather,
              isSunnyCourse: isSunnyCourse,
              totalStayMinutes: totalStay,
              spotCount: spotCount,
            ),
          ),
        )
        .toList();

    final legs = _buildTransitLegs(
      area: raw.area,
      weatherType: raw.weatherType,
      departure: condition.departure,
      spotNames: spots.map((s) => s.name).toList(),
    );

    final courseComment = _outfit.forCourse(
      isSunnyCourse: isSunnyCourse,
      totalStayMinutes: totalStay,
      spotCount: spotCount,
      avgPrecip: avgPrecip,
      minTemp: minTemp,
    );

    return CoursePlan(
      id: raw.id,
      weatherType: raw.weatherType,
      title: raw.title,
      theme: raw.theme,
      summary: raw.summary,
      estimatedBudget: raw.estimatedBudget,
      estimatedDuration: raw.estimatedDuration,
      spots: spots,
      travelLegs: legs,
      courseOutfitComment: courseComment,
    );
  }

  List<TravelLeg> _buildTransitLegs({
    required String area,
    required String weatherType,
    required String departure,
    required List<String> spotNames,
  }) {
    if (spotNames.isEmpty) return const [];
    final dep = departure.trim().isEmpty ? '出発地点' : departure.trim();

    final legs = <TravelLeg>[];
    legs.add(_estimateTransitLeg(
      area: area,
      weatherType: weatherType,
      from: dep,
      to: spotNames.first,
      isEdge: true,
      fromAreaKnownSpot: null,
      toAreaKnownSpot: spotNames.first,
    ));
    for (var i = 0; i < spotNames.length - 1; i++) {
      legs.add(_estimateTransitLeg(
        area: area,
        weatherType: weatherType,
        from: spotNames[i],
        to: spotNames[i + 1],
        isEdge: false,
        fromAreaKnownSpot: spotNames[i],
        toAreaKnownSpot: spotNames[i + 1],
      ));
    }
    legs.add(_estimateTransitLeg(
      area: area,
      weatherType: weatherType,
      from: spotNames.last,
      to: dep,
      isEdge: true,
      fromAreaKnownSpot: spotNames.last,
      toAreaKnownSpot: null,
    ));
    return legs;
  }

  TravelLeg _estimateTransitLeg({
    required String area,
    required String weatherType,
    required String from,
    required String to,
    required bool isEdge,
    required String? fromAreaKnownSpot,
    required String? toAreaKnownSpot,
  }) {
    final distanceKm = _estimateDistanceKm(
      area: area,
      fromSpotName: fromAreaKnownSpot,
      toSpotName: toAreaKnownSpot,
    );

    final key = '$area|$weatherType|$from->$to|${isEdge ? 'edge' : 'mid'}';
    final h = key.hashCode.abs();

    // Public transit priority.
    // - If distance known: use distance-based estimate + small overhead.
    // - Else: fallback to previous hash-based estimate.
    final minutes = distanceKm != null
        ? _estimateTransitMinutes(distanceKm, isEdge: isEdge)
        : (isEdge ? (22 + (h % 26)) : (10 + (h % 21)));

    final cost = distanceKm != null
        ? _estimateTransitCostYen(distanceKm, isEdge: isEdge)
        : (((isEdge ? 280 : 190) + (h % 520)) / 10).round() * 10;

    final rainy = weatherType == 'rainy';
    final note = _legNote(
      rainy: rainy,
      isEdge: isEdge,
      distanceKm: distanceKm,
    );

    final url = _googleMapsTransitUrl(origin: from, destination: to);
    return TravelLeg(
      mode: 'transit',
      from: from,
      to: to,
      minutes: minutes,
      costYen: cost,
      distanceKm: distanceKm,
      note: note,
      googleMapsUrl: url,
    );
  }

  String _googleMapsTransitUrl({
    required String origin,
    required String destination,
  }) {
    final o = Uri.encodeComponent(origin);
    final d = Uri.encodeComponent(destination);
    return 'https://www.google.com/maps/dir/?api=1&origin=$o&destination=$d&travelmode=transit';
  }

  String _legNote({
    required bool rainy,
    required bool isEdge,
    required double? distanceKm,
  }) {
    final base = rainy
        ? (isEdge ? '雨の日は駅直結の動線が安心' : '乗り換え少なめを想定')
        : (isEdge ? '混雑時間帯は余裕を見て移動' : '寄り道しやすい区間');
    if (distanceKm == null) return base;
    if (distanceKm < 0.8) return '$base（徒歩区間が多め）';
    if (distanceKm < 2.0) return '$base（近距離移動）';
    return base;
  }

  int _estimateTransitMinutes(double distanceKm, {required bool isEdge}) {
    // Average including station access/wait/transfer.
    // mid: 25 km/h + 6 min overhead, edge: +10 min overhead
    final speedKmh = 25.0;
    final rideMinutes = (distanceKm / speedKmh) * 60.0;
    final overhead = isEdge ? 12.0 : 6.0;
    final total = rideMinutes + overhead;
    final rounded = (total / 2).round() * 2; // round to 2-min steps
    return rounded.clamp(6, 90);
  }

  int _estimateTransitCostYen(double distanceKm, {required bool isEdge}) {
    // Very rough fare model.
    // Base fare + per-km component, rounded to 10 yen.
    final base = isEdge ? 230 : 180;
    final perKm = 18.0; // yen/km
    final raw = base + (distanceKm * perKm);
    return ((raw) / 10).round() * 10;
  }

  double? _estimateDistanceKm({
    required String area,
    required String? fromSpotName,
    required String? toSpotName,
  }) {
    if (fromSpotName == null || toSpotName == null) return null;
    final a = _pseudoLatLng(area, fromSpotName);
    final b = _pseudoLatLng(area, toSpotName);
    return _haversineKm(a.$1, a.$2, b.$1, b.$2);
  }

  // Pseudo coordinates around an area centroid (APIなしのMVP向け).
  // Deterministic for (area, name) so legs don't "jump" every render.
  (double, double) _pseudoLatLng(String area, String name) {
    final center = switch (area) {
      '北海道' => (43.0642, 141.3469), // Sapporo
      '東北' => (38.2682, 140.8694), // Sendai
      '関東' => (35.6812, 139.7671), // Tokyo
      '中部' => (35.1706, 136.8815), // Nagoya
      '近畿' => (34.7025, 135.4959), // Osaka
      '中国' => (34.3966, 132.4596), // Hiroshima
      '四国' => (33.5597, 133.5311), // Kochi
      '九州' => (33.5902, 130.4017), // Fukuoka
      _ => (35.6812, 139.7671),
    };
    final h = ('$area|$name').hashCode;
    // jitter within ~5km
    final jLat = (((h >> 3) % 1000) - 500) / 100000.0; // ~±0.005
    final jLng = (((h >> 13) % 1000) - 500) / 100000.0;
    return (center.$1 + jLat, center.$2 + jLng);
  }

  double _haversineKm(double lat1, double lon1, double lat2, double lon2) {
    const r = 6371.0;
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a = (sin(dLat / 2) * sin(dLat / 2)) +
        cos(_degToRad(lat1)) *
            cos(_degToRad(lat2)) *
            (sin(dLon / 2) * sin(dLon / 2));
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return r * c;
  }

  double _degToRad(double deg) => deg * (pi / 180.0);
}
