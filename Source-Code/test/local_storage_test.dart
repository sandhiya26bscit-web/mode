import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rentora/main.dart';
import 'package:rentora/services/local_storage_service.dart';
import 'package:rentora/state/app_state.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  group('LocalStorageService persistence', () {
    test('stores schema version and restores all categories after reload',
        () async {
      final storage = await LocalStorageService.create();
      expect(storage.storageVersion, LocalStorageService.currentStorageVersion);

      await storage.saveThemeMode(ThemeMode.dark);
      await storage.saveUserProfile(
        name: 'Sandhiya VR',
        email: 'sandhiya@rentora.in',
      );
      await storage.saveBookmarkedTopics({'lease-essentials', 'deposit-rules'});
      await storage.saveBookmarkedModules({'mod-maintenance'});
      await storage.saveCompletedTopics(
        {'lease-essentials', 'deposit-rules', 'rent-receipts'},
      );
      await storage.saveCheckedChecklist(
        {'chk-signed-copy', 'mo-chk-written-notice'},
      );
      await storage.saveQuizStats(bestScore: 26, lastScore: 22, attempts: 3);

      // Simulate fresh app restart reading from persistent storage.
      final restartedStorage = await LocalStorageService.create();
      final data = restartedStorage.loadAll();

      expect(data.themeMode, ThemeMode.dark);
      expect(data.userName, 'Sandhiya VR');
      expect(data.userEmail, 'sandhiya@rentora.in');
      expect(data.bookmarkedTopicIds, {'lease-essentials', 'deposit-rules'});
      expect(data.bookmarkedModuleIds, {'mod-maintenance'});
      expect(
        data.completedTopicIds,
        {'lease-essentials', 'deposit-rules', 'rent-receipts'},
      );
      expect(
        data.checkedChecklistIds,
        {'chk-signed-copy', 'mo-chk-written-notice'},
      );
      expect(data.bestQuizScore, 26);
      expect(data.lastQuizScore, 22);
      expect(data.quizAttempts, 3);
    });

    test('clearProgress preserves user preferences while wiping progress',
        () async {
      final storage = await LocalStorageService.create();
      await storage.saveThemeMode(ThemeMode.dark);
      await storage.saveUserProfile(name: 'Alex', email: 'alex@example.com');
      await storage.saveBookmarkedTopics({'lease-essentials'});
      await storage.saveCompletedTopics({'lease-essentials'});
      await storage.saveCheckedChecklist({'chk-signed-copy'});
      await storage.saveQuizStats(bestScore: 18, lastScore: 18, attempts: 1);

      await storage.clearProgress();

      final data = (await LocalStorageService.create()).loadAll();
      expect(data.themeMode, ThemeMode.dark);
      expect(data.userName, 'Alex');
      expect(data.userEmail, 'alex@example.com');
      expect(data.bookmarkedTopicIds, isEmpty);
      expect(data.bookmarkedModuleIds, isEmpty);
      expect(data.completedTopicIds, isEmpty);
      expect(data.checkedChecklistIds, isEmpty);
      expect(data.bestQuizScore, 0);
      expect(data.lastQuizScore, isNull);
      expect(data.quizAttempts, 0);
    });
  });

  testWidgets('App retains all saved data and preferences after restarting',
      (tester) async {
    // First app session: save bookmarks, quiz scores, lessons, checklist, preferences.
    final firstSession = await AppState.load();
    await firstSession.setThemeMode(ThemeMode.dark);
    await firstSession.updateUserProfile(
      name: 'Priya Sharma',
      email: 'priya@rentora.in',
    );
    await firstSession.toggleBookmark('lease-essentials');
    await firstSession.toggleModuleBookmark('mod-deposits');
    await firstSession.toggleCompleted('lease-essentials');
    await firstSession.toggleCompleted('deposit-rules');
    await firstSession.toggleChecklistItem('chk-signed-copy');
    await firstSession.toggleChecklistItem('mo-chk-keys');
    await firstSession.recordQuizResult(27);

    await tester.pumpWidget(RentoraApp(appState: firstSession));
    await tester.pumpAndSettle();

    // Unmount first app instance to simulate closing the app completely.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();

    // Second app session: fresh AppState loaded from local storage.
    final restartedSession = await AppState.load();
    await tester.pumpWidget(RentoraApp(appState: restartedSession));
    await tester.pumpAndSettle();

    // Verify theme preference restored.
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);

    // Verify home progress percentage restored.
    expect(find.text('20% overall learning progress'), findsOneWidget);

    // Verify bookmarks and checklists restored.
    await tester.tap(find.text('Bookmarks').last);
    await tester.pumpAndSettle();
    expect(find.text('Bookmarks (2)'), findsOneWidget);
    expect(find.text('Checklist (2/14)'), findsOneWidget);

    // Verify profile details, quiz scores, and learning progress restored.
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Priya Sharma'), findsOneWidget);
    expect(find.text('priya@rentora.in'), findsOneWidget);
    expect(find.text('2 of 10 lessons completed'), findsOneWidget);
    expect(find.text('20%'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Quiz Scores'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('27/30'), findsWidgets);
  });
}
