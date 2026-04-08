import '../data/dummy_courses.dart';
import '../models/course_plan.dart';
import '../models/search_condition.dart';
import '../models/spot_plan.dart';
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
      courseOutfitComment: courseComment,
    );
  }
}
