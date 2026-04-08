import 'package:flutter/material.dart';

import '../services/course_service.dart';
import '../services/local_storage_service.dart';
import 'detail_screen.dart';
import 'result_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key, required this.storage});

  final LocalStorageService storage;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Future<_HistoryData> _load;

  @override
  void initState() {
    super.initState();
    _load = _fetch();
  }

  Future<_HistoryData> _fetch() async {
    final h = await widget.storage.loadSearchHistory();
    final s = await widget.storage.loadSavedCourses();
    return _HistoryData(history: h, saved: s);
  }

  Future<void> _reload() async {
    setState(() {
      _load = _fetch();
    });
    await _load;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('履歴'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: FutureBuilder<_HistoryData>(
        future: _load,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final data = snap.data!;
          return RefreshIndicator(
            onRefresh: _reload,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '検索履歴',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    if (data.history.isNotEmpty)
                      TextButton(
                        onPressed: () async {
                          await widget.storage.clearSearchHistory();
                          await _reload();
                        },
                        child: const Text('すべて削除'),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (data.history.isEmpty)
                  Text(
                    'まだ履歴はありません',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  )
                else
                  ...List.generate(data.history.length, (i) {
                    final e = data.history[i];
                    return Card(
                      child: ListTile(
                        title: Text(e.condition.summaryLine()),
                        subtitle: Text(
                          '${e.condition.date} ・ ${e.condition.departure}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            await widget.storage.removeSearchHistoryAt(i);
                            await _reload();
                          },
                        ),
                        onTap: () {
                          final svc = CourseService();
                          final sunny = svc.findById(e.sunnyCourseId);
                          final rainy = svc.findById(e.rainyCourseId);
                          if (sunny == null || rainy == null) return;
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ResultScreen(
                                storage: widget.storage,
                                condition: e.condition,
                                sunnyOverride: sunny,
                                rainyOverride: rainy,
                                appendHistory: false,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }),
                const SizedBox(height: 24),
                Text(
                  '保存したコース',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 8),
                if (data.saved.isEmpty)
                  Text(
                    '保存したコースはまだありません',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  )
                else
                  ...List.generate(data.saved.length, (i) {
                    final e = data.saved[i];
                    return Card(
                      child: ListTile(
                        title: Text(e.course.title),
                        subtitle: Text(
                          '${e.course.weatherType == 'sunny' ? '晴れ向け' : '雨向け'} ・ 約¥${e.course.estimatedBudget}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            await widget.storage.removeSavedCourseAt(i);
                            await _reload();
                          },
                        ),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailScreen(
                                storage: widget.storage,
                                course: e.course,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HistoryData {
  _HistoryData({required this.history, required this.saved});

  final List<SearchHistoryEntry> history;
  final List<SavedCourseEntry> saved;
}
