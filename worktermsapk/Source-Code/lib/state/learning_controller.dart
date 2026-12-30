import 'package:flutter/material.dart';

import 'package:workterms/data/content/glossary_data.dart';
import 'package:workterms/data/services/storage_service.dart';

/// What kind of learning item is being bookmarked.
enum BookmarkKind { term, guide, clause }

/// Local, offline learning state: bookmarks, mastery, recents and theme.
class LearningController extends ChangeNotifier {
  LearningController(this._storage) {
    _load();
  }

  final StorageService _storage;

  ThemeMode _themeMode = ThemeMode.system;
  final Set<String> _bookmarks = <String>{};
  final Set<String> _mastered = <String>{};
  final Set<String> _readGuides = <String>{};
  final Set<String> _readClauses = <String>{};
  final Set<String> _completedScenarios = <String>{};
  final List<String> _recentlyViewed = <String>[];
  final List<String> _searchHistory = <String>[];

  bool _dailyReminder = true;
  bool _practiceReminder = true;
  bool _progressSummary = false;
  int _quizBest = 0;
  int _quizAttempts = 0;
  int _quizLast = 0;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get dailyReminder => _dailyReminder;
  bool get practiceReminder => _practiceReminder;
  bool get progressSummary => _progressSummary;
  int get quizBest => _quizBest;
  int get quizAttempts => _quizAttempts;
  int get quizLast => _quizLast;
  Set<String> get bookmarks => Set<String>.unmodifiable(_bookmarks);
  Set<String> get mastered => Set<String>.unmodifiable(_mastered);
  Set<String> get readGuides => Set<String>.unmodifiable(_readGuides);
  Set<String> get readClauses => Set<String>.unmodifiable(_readClauses);
  Set<String> get completedScenarios =>
      Set<String>.unmodifiable(_completedScenarios);
  List<String> get recentlyViewed => List<String>.unmodifiable(_recentlyViewed);
  List<String> get searchHistory => List<String>.unmodifiable(_searchHistory);

  int get bookmarkCount => _bookmarks.length;
  int get masteredCount => _mastered.length;

  double get masteryProgress {
    if (kGlossaryTerms.isEmpty) return 0;
    return (_mastered.length / kGlossaryTerms.length).clamp(0.0, 1.0);
  }

  void _load() {
    final String theme = _storage.prefs.getString(StorageService.themeModeKey) ?? 'system';
    _themeMode = switch (theme) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    _bookmarks.addAll(_storage.readList(StorageService.bookmarksKey));
    _mastered.addAll(_storage.readList(StorageService.masteredKey));
    _readGuides.addAll(_storage.readList(StorageService.guideReadKey));
    _readClauses.addAll(_storage.readList(StorageService.clauseReadKey));
    _completedScenarios.addAll(_storage.readList(StorageService.scenariosDoneKey));
    _recentlyViewed.addAll(_storage.readList(StorageService.recentlyViewedKey));
    _searchHistory.addAll(_storage.readList(StorageService.searchHistoryKey));
    _dailyReminder = _storage.prefs.getBool(StorageService.dailyReminderKey) ?? true;
    _practiceReminder =
        _storage.prefs.getBool(StorageService.practiceReminderKey) ?? true;
    _progressSummary =
        _storage.prefs.getBool(StorageService.progressSummaryKey) ?? false;
    _quizBest = _storage.prefs.getInt(StorageService.quizBestKey) ?? 0;
    _quizAttempts = _storage.prefs.getInt(StorageService.quizAttemptsKey) ?? 0;
    _quizLast = _storage.prefs.getInt(StorageService.quizLastKey) ?? 0;
  }

  Future<void> setDailyReminder(bool value) async {
    _dailyReminder = value;
    await _storage.prefs.setBool(StorageService.dailyReminderKey, value);
    notifyListeners();
  }

  Future<void> setPracticeReminder(bool value) async {
    _practiceReminder = value;
    await _storage.prefs.setBool(StorageService.practiceReminderKey, value);
    notifyListeners();
  }

  Future<void> setProgressSummary(bool value) async {
    _progressSummary = value;
    await _storage.prefs.setBool(StorageService.progressSummaryKey, value);
    notifyListeners();
  }

  /// Records a completed quiz. Returns true when the score is a new best.
  Future<bool> recordQuizResult(int correct, int total) async {
    final int percent = total == 0 ? 0 : ((correct / total) * 100).round();
    final bool newBest = percent > _quizBest;
    if (newBest) _quizBest = percent;
    _quizLast = percent;
    _quizAttempts++;
    await _storage.prefs.setInt(StorageService.quizBestKey, _quizBest);
    await _storage.prefs.setInt(StorageService.quizLastKey, _quizLast);
    await _storage.prefs.setInt(StorageService.quizAttemptsKey, _quizAttempts);
    notifyListeners();
    return newBest;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    await _storage.prefs.setString(
      StorageService.themeModeKey,
      switch (mode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      },
    );
    notifyListeners();
  }

  static String _key(BookmarkKind kind, String id) => switch (kind) {
        BookmarkKind.term => id,
        BookmarkKind.guide => 'guide:$id',
        BookmarkKind.clause => 'clause:$id',
      };

  bool isBookmarked(String id, {BookmarkKind kind = BookmarkKind.term}) =>
      _bookmarks.contains(_key(kind, id));

  List<String> savedIdsOf(BookmarkKind kind) {
    final Set<String> result = <String>{};
    for (final String entry in _bookmarks) {
      switch (kind) {
        case BookmarkKind.term:
          if (!entry.startsWith('guide:') && !entry.startsWith('clause:')) {
            result.add(entry);
          }
          break;
        case BookmarkKind.guide:
          if (entry.startsWith('guide:')) {
            result.add(entry.substring('guide:'.length));
          }
          break;
        case BookmarkKind.clause:
          if (entry.startsWith('clause:')) {
            result.add(entry.substring('clause:'.length));
          }
          break;
      }
    }
    return result.toList(growable: false);
  }

  bool isMastered(String id) => _mastered.contains(id);
  bool isGuideRead(String id) => _readGuides.contains(id);
  bool isClauseRead(String id) => _readClauses.contains(id);
  bool isScenarioDone(String id) => _completedScenarios.contains(id);

  Future<void> toggleBookmark(
    String id, {
    BookmarkKind kind = BookmarkKind.term,
  }) async {
    final String key = _key(kind, id);
    if (_bookmarks.contains(key)) {
      _bookmarks.remove(key);
    } else {
      _bookmarks.add(key);
    }
    await _storage.writeList(StorageService.bookmarksKey, _bookmarks);
    notifyListeners();
  }

  Future<void> toggleMastered(String id) async {
    if (_mastered.contains(id)) {
      _mastered.remove(id);
    } else {
      _mastered.add(id);
    }
    await _storage.writeList(StorageService.masteredKey, _mastered);
    notifyListeners();
  }

  Future<void> markGuideRead(String id) async {
    if (!_readGuides.add(id)) return;
    await _storage.writeList(StorageService.guideReadKey, _readGuides);
    notifyListeners();
  }

  Future<void> markClauseRead(String id) async {
    if (!_readClauses.add(id)) return;
    await _storage.writeList(StorageService.clauseReadKey, _readClauses);
    notifyListeners();
  }

  Future<void> markScenarioDone(String id) async {
    if (!_completedScenarios.add(id)) return;
    await _storage.writeList(StorageService.scenariosDoneKey, _completedScenarios);
    notifyListeners();
  }

  /// Records a term view for the "Recently viewed" shelf.
  Future<void> markViewed(String id) async {
    _recentlyViewed.remove(id);
    _recentlyViewed.insert(0, id);
    if (_recentlyViewed.length > 12) {
      _recentlyViewed.removeRange(12, _recentlyViewed.length);
    }
    await _storage.writeList(StorageService.recentlyViewedKey, _recentlyViewed);
    notifyListeners();
  }

  Future<void> clearRecentlyViewed() async {
    _recentlyViewed.clear();
    await _storage.writeList(StorageService.recentlyViewedKey, _recentlyViewed);
    notifyListeners();
  }

  /// Adds a search phrase to the front of history, case-insensitively unique.
  Future<void> addSearch(String rawQuery) async {
    final String query = rawQuery.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (query.length < 2) return;
    _searchHistory.removeWhere(
      (String item) => item.toLowerCase() == query.toLowerCase(),
    );
    _searchHistory.insert(0, query);
    if (_searchHistory.length > 8) {
      _searchHistory.removeRange(8, _searchHistory.length);
    }
    await _storage.writeList(StorageService.searchHistoryKey, _searchHistory);
    notifyListeners();
  }

  Future<void> removeSearch(String query) async {
    _searchHistory.remove(query);
    await _storage.writeList(StorageService.searchHistoryKey, _searchHistory);
    notifyListeners();
  }

  Future<void> clearSearchHistory() async {
    _searchHistory.clear();
    await _storage.writeList(StorageService.searchHistoryKey, _searchHistory);
    notifyListeners();
  }
}
