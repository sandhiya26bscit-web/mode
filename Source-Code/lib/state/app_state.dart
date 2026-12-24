import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/rentora_data.dart';
import '../data/topic_search.dart';
import '../models/legal_topic.dart';
import '../services/local_storage_service.dart';
import '../services/notification_service.dart';

/// Persists Rentora bookmarks, lesson completion, checklist items, quiz stats,
/// and user preferences through [LocalStorageService].
class AppState extends ChangeNotifier {
  AppState(SharedPreferences prefs) : this.fromStorage(LocalStorageService(prefs));

  AppState.fromStorage(
    this._storage, {
    NotificationService? notificationService,
  }) : _notifications = notificationService ?? NotificationService() {
    _loadFromStorage();
  }

  final LocalStorageService _storage;
  final NotificationService _notifications;

  ThemeMode _themeMode = ThemeMode.system;
  String _userName = LocalStorageService.defaultUserName;
  String _userEmail = LocalStorageService.defaultUserEmail;
  Set<String> _bookmarkedTopicIds = <String>{};
  Set<String> _bookmarkedModuleIds = <String>{};
  Set<String> _completedTopicIds = <String>{};
  Set<String> _checkedChecklistIds = <String>{};
  int _bestQuizScore = 0;
  int? _lastQuizScore;
  int _quizAttempts = 0;
  bool _notificationsEnabled = false;
  ReminderFrequency _reminderFrequency = ReminderFrequency.daily;
  int _reminderHour = 9;
  int _reminderMinute = 0;

  /// Loads [LocalStorageService] and creates an initialized [AppState].
  static Future<AppState> load() async {
    final storage = await LocalStorageService.create();
    return AppState.fromStorage(storage);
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
  bool get notificationsEnabled => _notificationsEnabled;
  ReminderFrequency get reminderFrequency => _reminderFrequency;
  int get reminderHour => _reminderHour;
  int get reminderMinute => _reminderMinute;
  int get storageVersion => _storage.storageVersion;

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

  /// Enables or disables learning reminders, requesting permission when enabled.
  /// Returns `true` if the requested state was applied.
  Future<bool> setNotificationsEnabled(bool enabled) async {
    if (enabled) {
      final granted = await _notifications.requestPermission();
      if (!granted) {
        _notificationsEnabled = false;
        notifyListeners();
        await _saveNotificationPrefs();
        return false;
      }
      _notificationsEnabled = true;
    } else {
      _notificationsEnabled = false;
      await _notifications.cancelAll();
    }
    notifyListeners();
    await _saveNotificationPrefs();
    return true;
  }

  /// Updates reminder repeat frequency and persists locally.
  Future<void> setReminderFrequency(ReminderFrequency frequency) async {
    _reminderFrequency = frequency;
    notifyListeners();
    await _saveNotificationPrefs();
  }

  /// Updates preferred reminder time and persists locally.
  Future<void> setReminderTime({required int hour, required int minute}) async {
    _reminderHour = hour;
    _reminderMinute = minute;
    notifyListeners();
    await _saveNotificationPrefs();
  }

  /// Triggers an immediate sample learning reminder notification.
  Future<bool> sendTestReminder() => _notifications.sendTestReminder(
        frequency: _reminderFrequency,
        hour: _reminderHour,
        minute: _reminderMinute,
      );

  Future<void> _saveNotificationPrefs() => _storage.saveNotificationSettings(
        enabled: _notificationsEnabled,
        frequency: _reminderFrequency,
        hour: _reminderHour,
        minute: _reminderMinute,
      );

  /// Saves user display name and email offline.
  Future<void> updateUserProfile({
    required String name,
    required String email,
  }) async {
    final trimmedName = name.trim();
    final trimmedEmail = email.trim();
    _userName =
        trimmedName.isEmpty ? LocalStorageService.defaultUserName : trimmedName;
    _userEmail = trimmedEmail.isEmpty
        ? LocalStorageService.defaultUserEmail
        : trimmedEmail;
    notifyListeners();
    await _storage.saveUserProfile(name: _userName, email: _userEmail);
  }

  /// Sets and persists the user's preferred [ThemeMode].
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    await _storage.saveThemeMode(mode);
  }

  /// Cycles between light and dark theme based on current brightness.
  Future<void> toggleTheme(Brightness currentBrightness) => setThemeMode(
        currentBrightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark,
      );

  Future<void> toggleBookmark(String topicId) async {
    _toggleInSet(_bookmarkedTopicIds, topicId);
    notifyListeners();
    await _storage.saveBookmarkedTopics(_bookmarkedTopicIds);
  }

  Future<void> toggleModuleBookmark(String moduleId) async {
    _toggleInSet(_bookmarkedModuleIds, moduleId);
    notifyListeners();
    await _storage.saveBookmarkedModules(_bookmarkedModuleIds);
  }

  /// Removes all saved core topic and learning module bookmarks.
  Future<void> clearAllBookmarks() async {
    _bookmarkedTopicIds.clear();
    _bookmarkedModuleIds.clear();
    notifyListeners();
    await _storage.clearBookmarks();
  }

  /// Clears all saved rental and moving-out checklist ticks.
  Future<void> clearChecklist() async {
    _checkedChecklistIds.clear();
    notifyListeners();
    await _storage.clearChecklist();
  }

  Future<void> toggleCompleted(String topicId) async {
    _toggleInSet(_completedTopicIds, topicId);
    notifyListeners();
    await _storage.saveCompletedTopics(_completedTopicIds);
  }

  Future<void> toggleChecklistItem(String itemId) async {
    _toggleInSet(_checkedChecklistIds, itemId);
    notifyListeners();
    await _storage.saveCheckedChecklist(_checkedChecklistIds);
  }

  /// Saves a finished quiz attempt and updates best-score tracking.
  Future<void> recordQuizResult(int score) async {
    _lastQuizScore = score;
    _quizAttempts += 1;
    if (score > _bestQuizScore) {
      _bestQuizScore = score;
    }
    notifyListeners();
    await _storage.saveQuizStats(
      bestScore: _bestQuizScore,
      lastScore: _lastQuizScore,
      attempts: _quizAttempts,
    );
  }

  /// Clears stored learning progress while preserving user preferences.
  Future<void> resetProgress() async {
    _bookmarkedTopicIds.clear();
    _bookmarkedModuleIds.clear();
    _completedTopicIds.clear();
    _checkedChecklistIds.clear();
    _bestQuizScore = 0;
    _lastQuizScore = null;
    _quizAttempts = 0;
    notifyListeners();
    await _storage.clearProgress();
  }

  void _toggleInSet(Set<String> target, String itemId) {
    if (!target.add(itemId)) {
      target.remove(itemId);
    }
  }

  void _loadFromStorage() {
    final data = _storage.loadAll();
    _themeMode = data.themeMode;
    _userName = data.userName;
    _userEmail = data.userEmail;
    _bookmarkedTopicIds = data.bookmarkedTopicIds;
    _bookmarkedModuleIds = data.bookmarkedModuleIds;
    _completedTopicIds = data.completedTopicIds;
    _checkedChecklistIds = data.checkedChecklistIds;
    _bestQuizScore = data.bestQuizScore;
    _lastQuizScore = data.lastQuizScore;
    _quizAttempts = data.quizAttempts;
    _notificationsEnabled = data.notificationsEnabled;
    _reminderFrequency = data.reminderFrequency;
    _reminderHour = data.reminderHour;
    _reminderMinute = data.reminderMinute;
  }
}
