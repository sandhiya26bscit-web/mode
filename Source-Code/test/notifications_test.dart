import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rentora/main.dart';
import 'package:rentora/services/local_storage_service.dart';
import 'package:rentora/services/notification_service.dart';
import 'package:rentora/state/app_state.dart';

class _FakeNotificationBackend implements NotificationBackend {
  _FakeNotificationBackend({this.permissionResult = true});

  bool permissionResult;
  int permissionRequests = 0;
  int cancelCalls = 0;
  final List<({String title, String body})> sentReminders = [];

  @override
  Future<bool> requestPermission() async {
    permissionRequests += 1;
    return permissionResult;
  }

  @override
  Future<bool> showReminder({
    required String title,
    required String body,
  }) async {
    if (!permissionResult) {
      return false;
    }
    sentReminders.add((title: title, body: body));
    return true;
  }

  @override
  Future<void> cancelAll() async {
    cancelCalls += 1;
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  group('NotificationService and AppState settings', () {
    test('requests permission, persists settings, and sends test reminder',
        () async {
      final fake = _FakeNotificationBackend(permissionResult: true);
      final storage = await LocalStorageService.create();
      final state = AppState.fromStorage(
        storage,
        notificationService: NotificationService(fake),
      );

      expect(state.notificationsEnabled, isFalse);
      expect(state.reminderFrequency, ReminderFrequency.daily);

      final enabled = await state.setNotificationsEnabled(true);
      expect(enabled, isTrue);
      expect(fake.permissionRequests, 1);
      expect(state.notificationsEnabled, isTrue);

      await state.setReminderFrequency(ReminderFrequency.weekdays);
      await state.setReminderTime(hour: 19, minute: 30);

      final sent = await state.sendTestReminder();
      expect(sent, isTrue);
      expect(fake.sentReminders.length, 1);
      expect(fake.sentReminders.first.title, contains('Weekdays'));

      // Reload from local storage to verify persistence.
      final reloaded = (await LocalStorageService.create()).loadAll();
      expect(reloaded.notificationsEnabled, isTrue);
      expect(reloaded.reminderFrequency, ReminderFrequency.weekdays);
      expect(reloaded.reminderHour, 19);
      expect(reloaded.reminderMinute, 30);

      // Disabling cancels pending reminders.
      await state.setNotificationsEnabled(false);
      expect(fake.cancelCalls, 1);
      expect(state.notificationsEnabled, isFalse);
    });

    test('keeps reminders disabled when notification permission is denied',
        () async {
      final fake = _FakeNotificationBackend(permissionResult: false);
      final storage = await LocalStorageService.create();
      final state = AppState.fromStorage(
        storage,
        notificationService: NotificationService(fake),
      );

      final enabled = await state.setNotificationsEnabled(true);
      expect(enabled, isFalse);
      expect(state.notificationsEnabled, isFalse);
      expect(fake.permissionRequests, 1);

      final sent = await state.sendTestReminder();
      expect(sent, isFalse);
      expect(fake.sentReminders, isEmpty);
    });
  });

  testWidgets('ProfileScreen notification settings toggle, frequency, and test reminder',
      (tester) async {
    final fake = _FakeNotificationBackend(permissionResult: true);
    final storage = await LocalStorageService.create();
    final state = AppState.fromStorage(
      storage,
      notificationService: NotificationService(fake),
    );

    await tester.pumpWidget(RentoraApp(appState: state));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Learning Reminders'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('Learning Reminders')),
      alignment: 0.4,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learning Reminders'));
    await tester.pumpAndSettle();
    expect(state.notificationsEnabled, isTrue);
    expect(fake.permissionRequests, 1);

    await tester.tap(find.text('Weekly'));
    await tester.pumpAndSettle();
    expect(state.reminderFrequency, ReminderFrequency.weekly);

    await Scrollable.ensureVisible(
      tester.element(find.text('Send Test Reminder')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send Test Reminder'));
    await tester.pumpAndSettle();

    expect(fake.sentReminders.length, 1);
    expect(find.text('Test learning reminder sent.'), findsOneWidget);
  });
}
