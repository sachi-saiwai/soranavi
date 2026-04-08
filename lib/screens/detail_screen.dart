import 'package:flutter/material.dart';

import '../models/course_plan.dart';
import '../models/search_condition.dart';
import '../services/local_storage_service.dart';
import '../widgets/outfit_advice_box.dart';
import '../widgets/weather_chip.dart';
import 'history_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({
    super.key,
    required this.storage,
    required this.course,
    this.condition,
  });

  final LocalStorageService storage;
  final SearchCondition? condition;
  final CoursePlan course;

  Future<void> _save(BuildContext context) async {
    await storage.addSavedCourse(course);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('コースを保存しました')),
    );
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HistoryScreen(storage: storage),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(course.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            Text(
              course.theme,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              course.summary,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.35),
            ),
            if (condition != null) ...[
              const SizedBox(height: 12),
              Text(
                '検索条件: ${condition!.area} ・ ${condition!.date} ・ 出発 ${condition!.departure}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.payments_outlined, size: 20, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 6),
                Text('想定予算 約¥${course.estimatedBudget}'),
                const SizedBox(width: 16),
                Icon(Icons.schedule_outlined, size: 20, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 6),
                Text(course.estimatedDuration),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              '旅程',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 10),
            ..._timeline(context),
            const SizedBox(height: 20),
            OutfitAdviceBox(
              title: 'コース全体の服装ヒント',
              text: course.courseOutfitComment,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => _save(context),
              icon: const Icon(Icons.bookmark_add_outlined),
              label: const Text('保存する'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '保存後は履歴画面へ移動します（仕様 S-03 → S-04）。',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _timeline(BuildContext context) {
    final items = <Widget>[];
    var order = 1;
    for (final spot in course.spots) {
      items.add(
        Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
                      child: Text(
                        '$order',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            spot.name,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '滞在 約${spot.stayMinutes}分',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                WeatherChip(weather: spot.weather),
                const SizedBox(height: 10),
                OutfitAdviceBox(
                  title: 'この地点の服装',
                  text: spot.outfitAdvice,
                ),
              ],
            ),
          ),
        ),
      );
      order++;
    }
    return items;
  }
}
