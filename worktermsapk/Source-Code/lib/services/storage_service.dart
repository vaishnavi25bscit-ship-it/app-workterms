import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper around [SharedPreferences] so storage keys stay in one place.
class StorageService {
  StorageService(this.prefs);

  final SharedPreferences prefs;

  static const String themeModeKey = 'workterms.theme_mode';
  static const String bookmarksKey = 'workterms.bookmarks';
  static const String masteredKey = 'workterms.mastered';
  static const String recentlyViewedKey = 'workterms.recently_viewed';
  static const String searchHistoryKey = 'workterms.search_history';
  static const String guideReadKey = 'workterms.guides_read';
  static const String clauseReadKey = 'workterms.clauses_read';
  static const String scenariosDoneKey = 'workterms.scenarios_done';
  static const String dailyReminderKey = 'workterms.pref.daily_reminder';
  static const String practiceReminderKey = 'workterms.pref.practice_reminder';
  static const String progressSummaryKey = 'workterms.pref.progress_summary';
  static const String quizBestKey = 'workterms.quiz_best';
  static const String quizAttemptsKey = 'workterms.quiz_attempts';
  static const String quizLastKey = 'workterms.quiz_last';

  List<String> readList(String key) =>
      prefs.getStringList(key) ?? const <String>[];

  Future<void> writeList(String key, Iterable<String> values) =>
      prefs.setStringList(key, values.toList(growable: false));
}
