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
      runSpacing: 8,
      children: [
        _MiniChip(
          icon: _iconFor(weather.condition),
          label: weather.condition,
          color: scheme.primaryContainer,
          onColor: scheme.onPrimaryContainer,
        ),
        _MiniChip(
          icon: Icons.thermostat_rounded,
          label: '${weather.temperature}℃',
          color: scheme.surfaceContainerHighest,
          onColor: scheme.onSurfaceVariant,
        ),
        _MiniChip(
          icon: Icons.water_drop_outlined,
          label: '降水 ${weather.precipitationChance}%',
          color: scheme.secondaryContainer.withValues(alpha: 0.85),
          onColor: scheme.onSecondaryContainer,
        ),
      ],
    );
  }

  IconData _iconFor(String condition) {
    if (condition.contains('晴')) return Icons.wb_sunny_rounded;
    if (condition.contains('雨')) return Icons.umbrella_rounded;
    return Icons.cloud_rounded;
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip({
    required this.icon,
    required this.label,
    required this.color,
    required this.onColor,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Color onColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: onColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: onColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
