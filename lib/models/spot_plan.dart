import 'weather_info.dart';

class SpotPlan {
  const SpotPlan({
    required this.name,
    required this.stayMinutes,
    required this.weather,
    required this.outfitAdvice,
  });

  final String name;
  final int stayMinutes;
  final WeatherInfo weather;
  final String outfitAdvice;

  Map<String, dynamic> toJson() => {
        'name': name,
        'stayMinutes': stayMinutes,
        'weather': weather.toJson(),
        'outfitAdvice': outfitAdvice,
      };

  factory SpotPlan.fromJson(Map<String, dynamic> json) {
    return SpotPlan(
      name: json['name'] as String? ?? '',
      stayMinutes: json['stayMinutes'] as int? ?? 0,
      weather: WeatherInfo.fromJson(
        Map<String, dynamic>.from(json['weather'] as Map? ?? {}),
      ),
      outfitAdvice: json['outfitAdvice'] as String? ?? '',
    );
  }
}
