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
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: const Text('提案結果'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              scheme.primaryContainer.withValues(alpha: 0.2),
              scheme.surface,
            ],
          ),
        ),
        child: SafeArea(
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
            FilledButton.tonalIcon(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => HomeScreen(storage: widget.storage),
                  ),
                );
              },
              icon: const Icon(Icons.tune_rounded),
              label: const Text('条件を変更して再検索'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ),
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
    final scheme = theme.colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          colors: [
            scheme.primaryContainer.withValues(alpha: 0.55),
            scheme.surfaceContainerLow.withValues(alpha: 0.9),
          ],
        ),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.fact_check_rounded, color: scheme.primary, size: 22),
              const SizedBox(width: 8),
              Text(
                'この条件で提案しています',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SummaryLine(icon: Icons.flag_rounded, label: '目的', value: condition.purposes.join('、')),
          _SummaryLine(icon: Icons.local_offer_rounded, label: '興味', value: condition.interests.join('、')),
          _SummaryLine(icon: Icons.map_rounded, label: '地域', value: condition.area),
          _SummaryLine(icon: Icons.event_rounded, label: '日程', value: condition.date),
          _SummaryLine(icon: Icons.place_rounded, label: '出発', value: condition.departure),
          _SummaryLine(icon: Icons.payments_rounded, label: '予算', value: '¥${condition.budget}'),
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          SizedBox(
            width: 44,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
