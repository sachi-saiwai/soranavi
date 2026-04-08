class WeatherInfo {
  const WeatherInfo({
    required this.condition,
    required this.temperature,
    required this.precipitationChance,
  });

  final String condition;
  final int temperature;
  final int precipitationChance;

  Map<String, dynamic> toJson() => {
        'condition': condition,
        'temperature': temperature,
        'precipitationChance': precipitationChance,
      };

  factory WeatherInfo.fromJson(Map<String, dynamic> json) {
    return WeatherInfo(
      condition: json['condition'] as String? ?? '',
      temperature: json['temperature'] as int? ?? 0,
      precipitationChance: json['precipitationChance'] as int? ?? 0,
    );
  }
}
