import 'package:flutter/material.dart';

import '../models/course_plan.dart';
import '../models/search_condition.dart';
import '../services/course_service.dart';
import '../services/local_storage_service.dart';
import '../widgets/course_card.dart';
import 'detail_screen.dart';
import 'home_screen.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.storage,
    required this.condition,
    this.sunnyOverride,
    this.rainyOverride,
    this.appendHistory = true,
  });

  final LocalStorageService storage;
  final SearchCondition condition;
  final CoursePlan? sunnyOverride;
  final CoursePlan? rainyOverride;
  final bool appendHistory;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late final CoursePair _pair;
  bool _loggedHistory = false;

  @override
  void initState() {
    super.initState();
    final sunny = widget.sunnyOverride;
    final rainy = widget.rainyOverride;
    if (sunny != null && rainy != null) {
      _pair = CoursePair(sunny: sunny, rainy: rainy);
    } else {
      _pair = CourseService().pickCourses(widget.condition);
    }
    _appendHistoryOnce();
  }

  Future<void> _appendHistoryOnce() async {
    if (!widget.appendHistory) return;
    if (_loggedHistory) return;
    _loggedHistory = true;
    await widget.storage.appendSearchHistory(
      SearchHistoryEntry(
        at: DateTime.now().toUtc().toIso8601String(),
        condition: widget.condition,
        sunnyCourseId: _pair.sunny.id,
        rainyCourseId: _pair.rainy.id,
      ),
    );
  }

  void _openDetail(CoursePlan course) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(
          storage: widget.storage,
          condition: widget.condition,
          course: course,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('提案結果'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            _SummaryCard(condition: widget.condition),
            const SizedBox(height: 16),
            CourseCard(
              course: _pair.sunny,
              accentColor: Colors.orange.shade800,
              icon: Icons.wb_sunny_outlined,
              onOpenDetail: () => _openDetail(_pair.sunny),
            ),
            const SizedBox(height: 12),
            CourseCard(
              course: _pair.rainy,
              accentColor: scheme.primary,
              icon: Icons.umbrella_outlined,
              onOpenDetail: () => _openDetail(_pair.rainy),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => HomeScreen(storage: widget.storage),
                  ),
                );
              },
              icon: const Icon(Icons.edit_outlined),
              label: const Text('条件を変更して再検索'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.condition});

  final SearchCondition condition;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '検索条件',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text('目的: ${condition.purposes.join('、')}', style: theme.textTheme.bodyMedium),
            Text('興味: ${condition.interests.join('、')}', style: theme.textTheme.bodyMedium),
            Text('地域: ${condition.area}', style: theme.textTheme.bodyMedium),
            Text('日程: ${condition.date}', style: theme.textTheme.bodyMedium),
            Text('出発: ${condition.departure}', style: theme.textTheme.bodyMedium),
            Text('予算: ¥${condition.budget}', style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
