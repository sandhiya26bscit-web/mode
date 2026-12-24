import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rentora/main.dart';
import 'package:rentora/state/app_state.dart';
import 'package:rentora/theme/app_theme.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('Light and dark themes use Material 3 with distinct surfaces', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();

    expect(light.useMaterial3, isTrue);
    expect(light.brightness, Brightness.light);
    expect(light.colorScheme.brightness, Brightness.light);
    expect(light.scaffoldBackgroundColor, AppTheme.lightCanvas);
    expect(light.colorScheme.surface, Colors.white);

    expect(dark.useMaterial3, isTrue);
    expect(dark.brightness, Brightness.dark);
    expect(dark.colorScheme.brightness, Brightness.dark);
    expect(dark.scaffoldBackgroundColor, isNot(light.scaffoldBackgroundColor));
    expect(dark.colorScheme.surface, isNot(light.colorScheme.surface));
  });

  testWidgets('Switches between light and dark themes and persists locally',
      (tester) async {
    final firstState = await AppState.load();
    await tester.pumpWidget(RentoraApp(appState: firstState));
    await tester.pumpAndSettle();

    // Toggle dark mode from the top AppBar button.
    await tester.tap(find.byTooltip('Switch to dark theme'));
    await tester.pumpAndSettle();
    expect(firstState.themeMode, ThemeMode.dark);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );

    // Open Profile tab and switch via the Light / Dark / System selector.
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Dark Theme'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('Light')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();
    expect(firstState.themeMode, ThemeMode.light);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(firstState.themeMode, ThemeMode.dark);

    // Simulate closing and restarting the app; verify dark mode persists.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();

    final restartedState = await AppState.load();
    expect(restartedState.themeMode, ThemeMode.dark);
    await tester.pumpWidget(RentoraApp(appState: restartedState));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    expect(find.byTooltip('Switch to light theme'), findsOneWidget);

    // Toggle back to light theme and verify persistence.
    await tester.tap(find.byTooltip('Switch to light theme'));
    await tester.pumpAndSettle();
    expect((await AppState.load()).themeMode, ThemeMode.light);
  });
}
