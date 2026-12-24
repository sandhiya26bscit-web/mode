import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// How often Rentora learning reminders should repeat.
enum ReminderFrequency {
  daily(label: 'Daily'),
  weekdays(label: 'Weekdays'),
  weekly(label: 'Weekly');

  const ReminderFrequency({required this.label});

  final String label;
}

/// Curated practical learning reminder prompts shown to tenants.
const List<String> kLearningReminderTips = [
  'Lease Check: Review deposit refund timelines and lock-in clauses before signing.',
  'Rent Record: Always add the month and unit note to digital rent transfers.',
  'Privacy Tip: Routine landlord visits normally require 24–48 hours advance notice.',
  'Repair Tip: Report plumbing or electrical issues in writing with clear photos.',
  'Move-Out Tip: Take timestamped walkthrough photos before returning your keys.',
];

/// Platform abstraction for requesting notification permission and delivering reminders.
abstract class NotificationBackend {
  Future<bool> requestPermission();

  Future<bool> showReminder({
    required String title,
    required String body,
  });

  Future<void> cancelAll();
}

/// Default backend invoking Android's native notification channel via [MethodChannel].
class MethodChannelNotificationBackend implements NotificationBackend {
  const MethodChannelNotificationBackend();

  static const MethodChannel _channel =
      MethodChannel('com.rentora.rentora/notifications');

  bool get _supportsNativeChannel =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<bool> requestPermission() async {
    if (!_supportsNativeChannel) {
      return true;
    }
    final granted = await _channel.invokeMethod<bool>('requestPermission');
    return granted ?? false;
  }

  @override
  Future<bool> showReminder({
    required String title,
    required String body,
  }) async {
    if (!_supportsNativeChannel) {
      return true;
    }
    final shown = await _channel.invokeMethod<bool>(
      'showReminder',
      <String, String>{
        'title': title,
        'body': body,
      },
    );
    return shown ?? false;
  }

  @override
  Future<void> cancelAll() async {
    if (!_supportsNativeChannel) {
      return;
    }
    await _channel.invokeMethod<void>('cancelAll');
  }
}

/// Manages learning reminder permissions, scheduling metadata, and test reminders.
class NotificationService {
  NotificationService([NotificationBackend? backend])
      : _backend = backend ?? const MethodChannelNotificationBackend();

  final NotificationBackend _backend;

  Future<bool> requestPermission() => _backend.requestPermission();

  Future<bool> sendTestReminder({
    required ReminderFrequency frequency,
    required int hour,
    required int minute,
  }) {
    final tipIndex = (hour + minute + frequency.index) % kLearningReminderTips.length;
    final body = kLearningReminderTips[tipIndex];
    return _backend.showReminder(
      title: 'Rentora Reminder (${frequency.label})',
      body: body,
    );
  }

  Future<void> cancelAll() => _backend.cancelAll();
}
