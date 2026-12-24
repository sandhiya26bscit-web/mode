import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Immutable snapshot of all user data restored from local storage on app launch.
class LocalStorageData {
  const LocalStorageData({
    required this.themeMode,
    required this.userName,
    required this.userEmail,
    required this.bookmarkedTopicIds,
    required this.bookmarkedModuleIds,
    required this.completedTopicIds,
    required this.checkedChecklistIds,
    required this.bestQuizScore,
    required this.lastQuizScore,
    required this.quizAttempts,
  });

  final ThemeMode themeMode;
  final String userName;
  final String userEmail;
  final Set<String> bookmarkedTopicIds;
  final Set<String> bookmarkedModuleIds;
  final Set<String> completedTopicIds;
  final Set<String> checkedChecklistIds;
  final int bestQuizScore;
  final int? lastQuizScore;
  final int quizAttempts;
}

/// Offline local storage service backed by [SharedPreferences].
///
/// Persists bookmarks, quiz scores, completed lessons, checklist progress,
/// and user preferences (theme mode, display name, and email).
class LocalStorageService {
  LocalStorageService(this._prefs);

  static const String keyStorageVersion = 'rentora_storage_version';
  static const int currentStorageVersion = 1;

  static const String keyThemeMode = 'rentora_theme_mode';
  static const String keyUserName = 'rentora_user_name';
  static const String keyUserEmail = 'rentora_user_email';
  static const String keyBookmarks = 'rentora_bookmarks';
  static const String keyBookmarkedModules = 'rentora_bookmarked_modules';
  static const String keyCompletedTopics = 'rentora_completed_topics';
  static const String keyChecklist = 'rentora_checklist';
  static const String keyBestScore = 'rentora_best_quiz_score';
  static const String keyLastScore = 'rentora_last_quiz_score';
  static const String keyQuizAttempts = 'rentora_quiz_attempts';

  static const String defaultUserName = 'Tenant Learner';
  static const String defaultUserEmail = 'tenant@rentora.local';

  final SharedPreferences _prefs;

  /// Creates an initialized [LocalStorageService] backed by device storage.
  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getInt(keyStorageVersion) == null) {
      await prefs.setInt(keyStorageVersion, currentStorageVersion);
    }
    return LocalStorageService(prefs);
  }

  /// Reads all stored Rentora data into a typed [LocalStorageData] snapshot.
  LocalStorageData loadAll() {
    final storedTheme = _prefs.getString(keyThemeMode);
    final themeMode = ThemeMode.values.firstWhere(
      (mode) => mode.name == storedTheme,
      orElse: () => ThemeMode.system,
    );

    return LocalStorageData(
      themeMode: themeMode,
      userName: _prefs.getString(keyUserName) ?? defaultUserName,
      userEmail: _prefs.getString(keyUserEmail) ?? defaultUserEmail,
      bookmarkedTopicIds:
          (_prefs.getStringList(keyBookmarks) ?? const <String>[]).toSet(),
      bookmarkedModuleIds:
          (_prefs.getStringList(keyBookmarkedModules) ?? const <String>[])
              .toSet(),
      completedTopicIds:
          (_prefs.getStringList(keyCompletedTopics) ?? const <String>[])
              .toSet(),
      checkedChecklistIds:
          (_prefs.getStringList(keyChecklist) ?? const <String>[]).toSet(),
      bestQuizScore: _prefs.getInt(keyBestScore) ?? 0,
      lastQuizScore: _prefs.getInt(keyLastScore),
      quizAttempts: _prefs.getInt(keyQuizAttempts) ?? 0,
    );
  }

  int get storageVersion =>
      _prefs.getInt(keyStorageVersion) ?? currentStorageVersion;

  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setString(keyThemeMode, mode.name);

  Future<void> saveUserProfile({
    required String name,
    required String email,
  }) async {
    await _prefs.setString(keyUserName, name);
    await _prefs.setString(keyUserEmail, email);
  }

  Future<void> saveBookmarkedTopics(Set<String> ids) =>
      _prefs.setStringList(keyBookmarks, ids.toList(growable: false));

  Future<void> saveBookmarkedModules(Set<String> ids) =>
      _prefs.setStringList(keyBookmarkedModules, ids.toList(growable: false));

  Future<void> saveCompletedTopics(Set<String> ids) =>
      _prefs.setStringList(keyCompletedTopics, ids.toList(growable: false));

  Future<void> saveCheckedChecklist(Set<String> ids) =>
      _prefs.setStringList(keyChecklist, ids.toList(growable: false));

  Future<void> saveQuizStats({
    required int bestScore,
    required int? lastScore,
    required int attempts,
  }) async {
    await _prefs.setInt(keyBestScore, bestScore);
    await _prefs.setInt(keyQuizAttempts, attempts);
    if (lastScore == null) {
      await _prefs.remove(keyLastScore);
    } else {
      await _prefs.setInt(keyLastScore, lastScore);
    }
  }

  Future<void> clearBookmarks() async {
    await _prefs.remove(keyBookmarks);
    await _prefs.remove(keyBookmarkedModules);
  }

  Future<void> clearChecklist() => _prefs.remove(keyChecklist);

  /// Clears progress records while keeping user preferences (theme, name, email).
  Future<void> clearProgress() async {
    await clearBookmarks();
    await _prefs.remove(keyCompletedTopics);
    await _prefs.remove(keyChecklist);
    await _prefs.remove(keyBestScore);
    await _prefs.remove(keyLastScore);
    await _prefs.remove(keyQuizAttempts);
  }
}
