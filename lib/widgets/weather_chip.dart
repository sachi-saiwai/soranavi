import 'package:flutter/material.dart';

import '../models/weather_info.dart';

class WeatherChip extends StatelessWidget {
  const WeatherChip({super.key, required this.weather});

  final WeatherInfo weather;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        Chip(
          avatar: Icon(
            _iconFor(weather.condition),
            size: 18,
            color: scheme.primary,
          ),
          label: Text(weather.condition),
        ),
        Chip(
          label: Text('${weather.temperature}℃'),
        ),
        Chip(
          label: Text('降水 ${weather.precipitationChance}%'),
        ),
      ],
    );
  }

  IconData _iconFor(String condition) {
    if (condition.contains('晴')) return Icons.wb_sunny_outlined;
    if (condition.contains('雨')) return Icons.umbrella_outlined;
    return Icons.cloud_outlined;
  }
}
