import 'spot_plan.dart';
import 'travel_leg.dart';

class CoursePlan {
  const CoursePlan({
    required this.id,
    required this.weatherType,
    required this.title,
    required this.theme,
    required this.summary,
    required this.estimatedBudget,
    required this.estimatedDuration,
    required this.spots,
    required this.travelLegs,
    required this.courseOutfitComment,
  });

  final String id;
  /// `sunny` or `rainy`
  final String weatherType;
  final String title;
  final String theme;
  final String summary;
  final int estimatedBudget;
  final String estimatedDuration;
  final List<SpotPlan> spots;
  /// Travel legs including outbound + between spots + return.
  /// Expected: `spots.length + 1` for full itinerary.
  final List<TravelLeg> travelLegs;
  final String courseOutfitComment;

  Map<String, dynamic> toJson() => {
        'id': id,
        'weatherType': weatherType,
        'title': title,
        'theme': theme,
        'summary': summary,
        'estimatedBudget': estimatedBudget,
        'estimatedDuration': estimatedDuration,
        'spots': spots.map((s) => s.toJson()).toList(),
        'travelLegs': travelLegs.map((l) => l.toJson()).toList(),
        'courseOutfitComment': courseOutfitComment,
      };

  factory CoursePlan.fromJson(Map<String, dynamic> json) {
    return CoursePlan(
      id: json['id'] as String? ?? '',
      weatherType: json['weatherType'] as String? ?? 'sunny',
      title: json['title'] as String? ?? '',
      theme: json['theme'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      estimatedBudget: json['estimatedBudget'] as int? ?? 0,
      estimatedDuration: json['estimatedDuration'] as String? ?? '',
      courseOutfitComment: json['courseOutfitComment'] as String? ?? '',
      spots: (json['spots'] as List<dynamic>? ?? [])
          .map((e) => SpotPlan.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      travelLegs: (json['travelLegs'] as List<dynamic>? ?? [])
          .map((e) => TravelLeg.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }

  int get totalStayMinutes =>
      spots.fold<int>(0, (sum, s) => sum + s.stayMinutes);
}
