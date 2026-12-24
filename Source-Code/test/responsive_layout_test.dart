import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rentora/main.dart';
import 'package:rentora/state/app_state.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  Future<void> pumpAtSize(
    WidgetTester tester, {
    required Size size,
    double textScale = 1.0,
  }) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = await AppState.load();
    await state.toggleBookmark('lease-essentials');
    await state.toggleCompleted('lease-essentials');
    await state.recordQuizResult(20);

    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(
          size: size,
          textScaler: TextScaler.linear(textScale),
        ),
        child: RentoraApp(appState: state),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Small phone (320x640) renders all 5 tabs without overflow',
      (tester) async {
    await pumpAtSize(tester, size: const Size(320, 640));

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    for (final tab in ['Topics', 'Bookmarks', 'Quiz', 'Profile', 'Home']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'overflow on $tab');
    }
  });

  testWidgets('Tablet (1024x768) switches to NavigationRail without overflow',
      (tester) async {
    await pumpAtSize(tester, size: const Size(1024, 768));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    for (final tab in ['Topics', 'Bookmarks', 'Quiz', 'Profile', 'Home']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'overflow on $tab');
    }
  });

  testWidgets('Landscape wide (900x400) adapts with NavigationRail without overflow',
      (tester) async {
    await pumpAtSize(tester, size: const Size(900, 400));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    for (final tab in ['Topics', 'Quiz', 'Home']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'overflow on $tab');
    }
  });

  testWidgets('Large accessibility text scale (1.4x) renders cleanly',
      (tester) async {
    await pumpAtSize(
      tester,
      size: const Size(360, 800),
      textScale: 1.4,
    );

    expect(find.byType(NavigationBar), findsOneWidget);
    for (final tab in ['Topics', 'Bookmarks', 'Quiz', 'Profile', 'Home']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'overflow on $tab');
    }
  });
}
