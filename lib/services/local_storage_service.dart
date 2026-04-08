import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/course_plan.dart';
import '../models/search_condition.dart';

class SearchHistoryEntry {
  SearchHistoryEntry({
    required this.at,
    required this.condition,
    required this.sunnyCourseId,
    required this.rainyCourseId,
  });

  final String at;
  final SearchCondition condition;
  final String sunnyCourseId;
  final String rainyCourseId;

  Map<String, dynamic> toJson() => {
        'at': at,
        'condition': condition.toJson(),
        'sunnyCourseId': sunnyCourseId,
        'rainyCourseId': rainyCourseId,
      };

  factory SearchHistoryEntry.fromJson(Map<String, dynamic> json) {
    return SearchHistoryEntry(
      at: json['at'] as String? ?? '',
      condition: SearchCondition.fromJson(
        Map<String, dynamic>.from(json['condition'] as Map? ?? {}),
      ),
      sunnyCourseId: json['sunnyCourseId'] as String? ?? '',
      rainyCourseId: json['rainyCourseId'] as String? ?? '',
    );
  }
}

class SavedCourseEntry {
  SavedCourseEntry({required this.savedAt, required this.course});

  final String savedAt;
  final CoursePlan course;

  Map<String, dynamic> toJson() => {
        'savedAt': savedAt,
        'course': course.toJson(),
      };

  factory SavedCourseEntry.fromJson(Map<String, dynamic> json) {
    return SavedCourseEntry(
      savedAt: json['savedAt'] as String? ?? '',
      course: CoursePlan.fromJson(
        Map<String, dynamic>.from(json['course'] as Map? ?? {}),
      ),
    );
  }
}

class LocalStorageService {
  static const _keyLastSearch = 'wrp_last_search';
  static const _keyHistory = 'wrp_search_history';
  static const _keySaved = 'wrp_saved_courses';
  static const _maxHistory = 30;

  Future<void> saveLastSearch(SearchCondition c) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_keyLastSearch, jsonEncode(c.toJson()));
  }

  Future<SearchCondition?> loadLastSearch() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_keyLastSearch);
    if (raw == null || raw.isEmpty) return null;
    try {
      return SearchCondition.fromJson(
        Map<String, dynamic>.from(jsonDecode(raw) as Map),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> appendSearchHistory(SearchHistoryEntry entry) async {
    final p = await SharedPreferences.getInstance();
    final list = await loadSearchHistory();
    list.insert(0, entry);
    if (list.length > _maxHistory) {
      list.removeRange(_maxHistory, list.length);
    }
    await p.setString(
      _keyHistory,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }

  Future<List<SearchHistoryEntry>> loadSearchHistory() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_keyHistory);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => SearchHistoryEntry.fromJson(
                Map<String, dynamic>.from(e as Map),
              ))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> clearSearchHistory() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_keyHistory);
  }

  Future<void> removeSearchHistoryAt(int index) async {
    final list = await loadSearchHistory();
    if (index < 0 || index >= list.length) return;
    list.removeAt(index);
    final p = await SharedPreferences.getInstance();
    await p.setString(
      _keyHistory,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> addSavedCourse(CoursePlan course) async {
    final p = await SharedPreferences.getInstance();
    final list = await loadSavedCourses();
    final entry = SavedCourseEntry(
      savedAt: DateTime.now().toUtc().toIso8601String(),
      course: course,
    );
    list.insert(0, entry);
    await p.setString(
      _keySaved,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }

  Future<List<SavedCourseEntry>> loadSavedCourses() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_keySaved);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => SavedCourseEntry.fromJson(
                Map<String, dynamic>.from(e as Map),
              ))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> removeSavedCourseAt(int index) async {
    final list = await loadSavedCourses();
    if (index < 0 || index >= list.length) return;
    list.removeAt(index);
    final p = await SharedPreferences.getInstance();
    await p.setString(
      _keySaved,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }
}
