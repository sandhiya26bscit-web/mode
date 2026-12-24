import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/rentora_data.dart';
import '../data/topic_search.dart';
import '../models/legal_topic.dart';

/// Persists Rentora bookmarks, lesson completion, checklist items, quiz stats, and theme mode.
class AppState extends ChangeNotifier {
  AppState(this._prefs) {
    _loadFromPrefs();
  }

  static const _keyThemeMode = 'rentora_theme_mode';
  static const _keyUserName = 'rentora_user_name';
  static const _keyUserEmail = 'rentora_user_email';
  static const _keyBookmarks = 'rentora_bookmarks';
  static const _keyBookmarkedModules = 'rentora_bookmarked_modules';
  static const _keyCompletedTopics = 'rentora_completed_topics';
  static const _keyChecklist = 'rentora_checklist';
  static const _keyBestScore = 'rentora_best_quiz_score';
  static const _keyLastScore = 'rentora_last_quiz_score';
  static const _keyQuizAttempts = 'rentora_quiz_attempts';

  final SharedPreferences _prefs;

  ThemeMode _themeMode = ThemeMode.system;
  String _userName = 'Tenant Learner';
  String _userEmail = 'tenant@rentora.local';
  Set<String> _bookmarkedTopicIds = <String>{};
  Set<String> _bookmarkedModuleIds = <String>{};
  Set<String> _completedTopicIds = <String>{};
  Set<String> _checkedChecklistIds = <String>{};
  int _bestQuizScore = 0;
  int? _lastQuizScore;
  int _quizAttempts = 0;

  /// Loads [SharedPreferences] and creates an initialized [AppState].
  static Future<AppState> load() async {
    final prefs = await SharedPreferences.getInstance();
    return AppState(prefs);
  }

  ThemeMode get themeMode => _themeMode;
  String get userName => _userName;
  String get userEmail => _userEmail;
  Set<String> get bookmarkedTopicIds => Set<String>.unmodifiable(_bookmarkedTopicIds);
  Set<String> get bookmarkedModuleIds => Set<String>.unmodifiable(_bookmarkedModuleIds);
  Set<String> get completedTopicIds => Set<String>.unmodifiable(_completedTopicIds);
  Set<String> get checkedChecklistIds => Set<String>.unmodifiable(_checkedChecklistIds);
  int get bestQuizScore => _bestQuizScore;
  int? get lastQuizScore => _lastQuizScore;
  int get quizAttempts => _quizAttempts;

  int get totalTopics => kRentoraTopics.length;
  int get completedCount => _completedTopicIds.length;
  double get progressRatio =>
      totalTopics == 0 ? 0.0 : completedCount / totalTopics;
  int get progressPercentage => (progressRatio * 100).round();
  int get checklistCompletedCount => _checkedChecklistIds.length;
  int get rentalChecklistCompletedCount => kMoveInChecklist
      .where((item) => _checkedChecklistIds.contains(item.id))
      .length;
  int get movingOutChecklistCompletedCount => kMovingOutChecklist
      .where((item) => _checkedChecklistIds.contains(item.id))
      .length;
  int get totalChecklistCount =>
      kMoveInChecklist.length + kMovingOutChecklist.length;
  double get checklistProgressRatio => totalChecklistCount == 0
      ? 0.0
      : checklistCompletedCount / totalChecklistCount;

  /// Number of completed lessons inside a specific [LegalCategory].
  int completedCountForCategory(LegalCategory category) => kRentoraTopics
      .where(
        (topic) =>
            topic.category == category && _completedTopicIds.contains(topic.id),
      )
      .length;

  /// Total number of core lessons inside a specific [LegalCategory].
  int totalCountForCategory(LegalCategory category) =>
      kRentoraTopics.where((topic) => topic.category == category).length;

  /// Returns the currently bookmarked [LegalTopic] objects in dataset order.
  List<LegalTopic> get bookmarkedTopics => kRentoraTopics
      .where((topic) => _bookmarkedTopicIds.contains(topic.id))
      .toList(growable: false);

  /// Returns the currently bookmarked [LearningModuleEntry] modules in order.
  List<LearningModuleEntry> get bookmarkedModules => kSearchableModules
      .where((module) => _bookmarkedModuleIds.contains(module.id))
      .toList(growable: false);

  /// Combined count of saved core topics and saved learning modules.
  int get totalBookmarksCount =>
      _bookmarkedTopicIds.length + _bookmarkedModuleIds.length;

  bool isBookmarked(String topicId) => _bookmarkedTopicIds.contains(topicId);
  bool isModuleBookmarked(String moduleId) =>
      _bookmarkedModuleIds.contains(moduleId);
  bool isCompleted(String topicId) => _completedTopicIds.contains(topicId);
  bool isChecklistChecked(String itemId) => _checkedChecklistIds.contains(itemId);

  /// Saves user display name and email offline.
  Future<void> updateUserProfile({
    required String name,
    required String email,
  }) async {
    final trimmedName = name.trim();
    final trimmedEmail = email.trim();
    _userName = trimmedName.isEmpty ? 'Tenant Learner' : trimmedName;
    _userEmail =
        trimmedEmail.isEmpty ? 'tenant@rentora.local' : trimmedEmail;
    notifyListeners();
    await _prefs.setString(_keyUserName, _userName);
    await _prefs.setString(_keyUserEmail, _userEmail);
  }

  /// Cycles between light and dark theme based on current brightness.
  Future<void> toggleTheme(Brightness currentBrightness) async {
    final nextMode =
        currentBrightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
    _themeMode = nextMode;
    notifyListeners();
    await _prefs.setString(_keyThemeMode, nextMode.name);
  }

  Future<void> toggleBookmark(String topicId) =>
      _toggleSetEntry(_bookmarkedTopicIds, _keyBookmarks, topicId);

  Future<void> toggleModuleBookmark(String moduleId) =>
      _toggleSetEntry(_bookmarkedModuleIds, _keyBookmarkedModules, moduleId);

  /// Removes all saved core topic and learning module bookmarks.
  Future<void> clearAllBookmarks() async {
    _bookmarkedTopicIds.clear();
    _bookmarkedModuleIds.clear();
    notifyListeners();
    await _prefs.remove(_keyBookmarks);
    await _prefs.remove(_keyBookmarkedModules);
  }

  /// Clears all saved rental and moving-out checklist ticks.
  Future<void> clearChecklist() async {
    _checkedChecklistIds.clear();
    notifyListeners();
    await _prefs.remove(_keyChecklist);
  }

  Future<void> toggleCompleted(String topicId) =>
      _toggleSetEntry(_completedTopicIds, _keyCompletedTopics, topicId);

  Future<void> toggleChecklistItem(String itemId) =>
      _toggleSetEntry(_checkedChecklistIds, _keyChecklist, itemId);

  /// Saves a finished quiz attempt and updates best-score tracking.
  Future<void> recordQuizResult(int score) async {
    _lastQuizScore = score;
    _quizAttempts += 1;
    if (score > _bestQuizScore) {
      _bestQuizScore = score;
    }
    notifyListeners();
    await _prefs.setInt(_keyLastScore, score);
    await _prefs.setInt(_keyQuizAttempts, _quizAttempts);
    await _prefs.setInt(_keyBestScore, _bestQuizScore);
  }

  /// Clears stored learning progress while preserving theme preference.
  Future<void> resetProgress() async {
    _bookmarkedTopicIds.clear();
    _bookmarkedModuleIds.clear();
    _completedTopicIds.clear();
    _checkedChecklistIds.clear();
    _bestQuizScore = 0;
    _lastQuizScore = null;
    _quizAttempts = 0;
    notifyListeners();
    await _prefs.remove(_keyBookmarks);
    await _prefs.remove(_keyBookmarkedModules);
    await _prefs.remove(_keyCompletedTopics);
    await _prefs.remove(_keyChecklist);
    await _prefs.remove(_keyBestScore);
    await _prefs.remove(_keyLastScore);
    await _prefs.remove(_keyQuizAttempts);
  }

  Future<void> _toggleSetEntry(
    Set<String> target,
    String prefsKey,
    String itemId,
  ) async {
    if (!target.add(itemId)) {
      target.remove(itemId);
    }
    notifyListeners();
    await _prefs.setStringList(prefsKey, target.toList(growable: false));
  }

  void _loadFromPrefs() {
    final storedTheme = _prefs.getString(_keyThemeMode);
    _themeMode = ThemeMode.values.firstWhere(
      (mode) => mode.name == storedTheme,
      orElse: () => ThemeMode.system,
    );
    _userName = _prefs.getString(_keyUserName) ?? 'Tenant Learner';
    _userEmail = _prefs.getString(_keyUserEmail) ?? 'tenant@rentora.local';
    _bookmarkedTopicIds =
        (_prefs.getStringList(_keyBookmarks) ?? const <String>[]).toSet();
    _bookmarkedModuleIds =
        (_prefs.getStringList(_keyBookmarkedModules) ?? const <String>[])
            .toSet();
    _completedTopicIds =
        (_prefs.getStringList(_keyCompletedTopics) ?? const <String>[]).toSet();
    _checkedChecklistIds =
        (_prefs.getStringList(_keyChecklist) ?? const <String>[]).toSet();
    _bestQuizScore = _prefs.getInt(_keyBestScore) ?? 0;
    _lastQuizScore = _prefs.getInt(_keyLastScore);
    _quizAttempts = _prefs.getInt(_keyQuizAttempts) ?? 0;
  }
}
