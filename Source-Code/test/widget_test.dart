import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rentora/data/rentora_data.dart';
import 'package:rentora/main.dart';
import 'package:rentora/state/app_state.dart';
import 'package:rentora/theme/app_theme.dart';
import 'package:rentora/widgets/house_plug_icon.dart';

void main() {
  Future<AppState> createCleanState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    return AppState.load();
  }

  Future<void> scrollAndTap(WidgetTester tester, Finder target) async {
    await tester.scrollUntilVisible(
      target,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('Home screen displays welcome, search, featured topics, and learning cards',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    expect(find.text('Rentora'), findsOneWidget);
    expect(find.text('Legal Awareness'), findsOneWidget);
    expect(find.text('Welcome to Rentora'), findsOneWidget);
    expect(find.text('0 / ${kRentoraTopics.length}'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Featured Topics'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Featured Topics'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Learning Guides'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Learning Guides'), findsOneWidget);
    expect(find.text('Reading Lease Clauses Before Signing'), findsWidgets);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2200));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'habitability');
    await tester.pumpAndSettle();
    expect(find.text('Featured Topics'), findsNothing);
    expect(find.text('Habitability Standards & Urgent Repairs'), findsOneWidget);
    expect(find.text('Reading Lease Clauses Before Signing'), findsNothing);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Featured Topics'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Featured Topics'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Learning Guides'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('Reading Lease Clauses Before Signing').first),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reading Lease Clauses Before Signing').first);
    await tester.pumpAndSettle();

    expect(find.text('Key Legal Points (Plain English)'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Real-Life Example'), 200);
    expect(find.text('Real-Life Example'), findsOneWidget);

    await scrollAndTap(tester, find.text('Bookmark'));
    await scrollAndTap(tester, find.text('Mark Completed'));

    expect(find.text('Bookmarked'), findsOneWidget);
    expect(find.text('Completed'), findsWidgets);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2200));
    await tester.pumpAndSettle();
    expect(find.text('1 / ${kRentoraTopics.length}'), findsOneWidget);

    await tester.tap(find.text('Bookmarks').last);
    await tester.pumpAndSettle();
    expect(find.text('Bookmarks (1)'), findsOneWidget);
    expect(find.text('Reading Lease Clauses Before Signing'), findsOneWidget);

    final totalChecklist = kMoveInChecklist.length + kMovingOutChecklist.length;
    await tester.tap(find.text('Checklist (0/$totalChecklist)'));
    await tester.pumpAndSettle();
    await scrollAndTap(
      tester,
      find.text('Keep a fully signed & dated lease copy'),
    );
    expect(find.text('Checklist (1/$totalChecklist)'), findsOneWidget);
  });

  testWidgets('5-tab app navigation (Home, Topics, Bookmarks, Quiz, Profile) works',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    // Home tab uses HousePlugIcon
    expect(find.byType(HousePlugIcon), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Topics'), findsOneWidget);
    expect(find.text('Bookmarks'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    // Topics tab
    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();
    expect(find.text('Browse Legal Topics'), findsOneWidget);

    // Bookmarks tab
    await tester.tap(find.text('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('Bookmarks (0)'), findsOneWidget);

    // Quiz tab
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Test Key Tenant Concepts'), findsOneWidget);
    expect(find.text('All Topics (30)'), findsOneWidget);

    await scrollAndTap(tester, find.text('Lease'));
    await scrollAndTap(tester, find.text('Start Quiz (6 Questions)'));

    for (var i = 1; i <= 6; i++) {
      expect(find.text('Question $i of 6'), findsOneWidget);
      await scrollAndTap(tester, find.text('A'));
      await tester.scrollUntilVisible(
        find.text(i < 6 ? 'Next Question' : 'See Results'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.text('Correct').evaluate().isNotEmpty ||
            find.text('Not quite — here is why:').evaluate().isNotEmpty,
        isTrue,
      );
      await tester.ensureVisible(
        find.text(i < 6 ? 'Next Question' : 'See Results'),
      );
      await tester.tap(find.text(i < 6 ? 'Next Question' : 'See Results'));
      await tester.pumpAndSettle();
    }

    expect(find.text('Quiz Complete'), findsOneWidget);
    expect(find.text('Correct'), findsOneWidget);
    expect(find.text('Incorrect'), findsOneWidget);
    expect(appState.quizAttempts, 1);

    // Profile tab & Reference navigation
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Tenant Learner'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Legal Reference & Red Flags'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Legal Reference & Red Flags'), findsOneWidget);
    await Scrollable.ensureVisible(
      tester.element(find.text('Legal Reference & Red Flags')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Legal Reference & Red Flags'));
    await tester.pumpAndSettle();
    expect(find.text('Common Tenant Red Flags'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Quiet Enjoyment'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Quiet Enjoyment'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Return to Home tab
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Rentora'), findsOneWidget);

    // Theme toggle
    await tester.tap(find.byTooltip('Switch to dark theme'));
    await tester.pumpAndSettle();
    expect(appState.themeMode, ThemeMode.dark);
  });

  testWidgets('Blue-and-white Material 3 theme tokens are configured',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme?.useMaterial3, isTrue);
    expect(app.theme?.colorScheme.primary, AppTheme.brandBlue);
    expect(app.theme?.colorScheme.surface, Colors.white);
    expect(app.theme?.scaffoldBackgroundColor, AppTheme.lightCanvas);
    expect(app.darkTheme?.useMaterial3, isTrue);
    expect(app.darkTheme?.colorScheme.brightness, Brightness.dark);
  });

  testWidgets('Rental agreements learning section displays overview, clauses, and examples',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await scrollAndTap(tester, find.text('Rental Agreements Guide').first);

    expect(find.text('Rental Agreements'), findsOneWidget);
    expect(find.text('Understanding Rental Agreements'), findsOneWidget);
    expect(find.text('Important Clauses'), findsOneWidget);
    expect(find.text('Rent Amount, Due Date & Late Fees'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Practical Examples'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Practical Examples'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Move-Out Painting & Wear'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Move-Out Painting & Wear'), findsOneWidget);
  });

  testWidgets('Security deposits section covers deposits, refunds, deductions, and payment records',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await scrollAndTap(tester, find.text('Security Deposits Guide').first);

    expect(find.text('Security Deposits'), findsOneWidget);
    expect(find.text('Deposits, Refunds & Records'), findsOneWidget);
    expect(find.text('Security Deposits & Caps'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Deposit Refunds & Inspection'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Deposit Refunds & Inspection'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Permitted vs. Unfair Deductions'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Permitted vs. Unfair Deductions'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Payment Records & Receipts'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Payment Records & Receipts'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Wear & Tear vs. Deductions'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Wear & Tear vs. Deductions'), findsOneWidget);
  });

  testWidgets('Rent payments section covers due dates, receipts, payment methods, and late payments',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await scrollAndTap(tester, find.text('Rent Payments Guide').first);

    expect(find.text('Rent Payments'), findsOneWidget);
    expect(find.text('Rent Payments & Receipts'), findsOneWidget);
    expect(find.text('Due Dates & Grace Periods'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Rent Receipts & Proof'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Rent Receipts & Proof'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Payment Methods & Safety'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Payment Methods & Safety'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Late Payments & Fee Rules'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Late Payments & Fee Rules'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Sample Payment Records'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Sample Payment Records'), findsOneWidget);
  });

  testWidgets('Tenant rights section explains rights and responsibilities with examples',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Tenant Rights Guide'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Tenant Rights Guide').first);
    await tester.tap(find.text('Tenant Rights Guide').first);
    await tester.pumpAndSettle();

    expect(find.text('Tenant Rights'), findsOneWidget);
    expect(find.text('Tenant Rights & Responsibilities'), findsOneWidget);
    expect(find.text('Your Tenant Rights'), findsOneWidget);
    expect(find.text('Safe & Habitable Living Conditions'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Your Responsibilities'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Your Responsibilities'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Pay Rent & Agreed Bills on Time'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Pay Rent & Agreed Bills on Time'), findsOneWidget);
  });

  testWidgets('Landlord responsibilities section explains duties, property care, and maintenance',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Landlord Responsibilities Guide'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Landlord Responsibilities Guide').first);
    await tester.tap(find.text('Landlord Responsibilities Guide').first);
    await tester.pumpAndSettle();

    expect(find.text('Landlord Responsibilities'), findsOneWidget);
    expect(find.text('Landlord Duties & Maintenance'), findsOneWidget);
    expect(find.text('Core Landlord Duties'), findsOneWidget);
    expect(find.text('Provide a Safe & Habitable Home'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Property Care & Maintenance'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Property Care & Maintenance'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Structural & Essential System Repairs'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Structural & Essential System Repairs'), findsOneWidget);
  });

  testWidgets('Property maintenance section covers repairs, plumbing, electrical, and checklists',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Property Maintenance Guide'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Property Maintenance Guide').first);
    await tester.tap(find.text('Property Maintenance Guide').first);
    await tester.pumpAndSettle();

    expect(find.text('Property Maintenance'), findsOneWidget);
    expect(find.text('Repairs, Plumbing & Electrical'), findsOneWidget);
    expect(find.text('Repairs & Written Requests'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Plumbing & Water Leaks'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Plumbing & Water Leaks'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Electrical Issues & Safety'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Electrical Issues & Safety'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Maintenance Checklists'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Maintenance Checklists'), findsOneWidget);
    expect(find.text('0/5'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Locate main water shut-off valve'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Locate main water shut-off valve'));
    await tester.pumpAndSettle();
    expect(find.text('1/5'), findsOneWidget);
  });

  testWidgets('Privacy awareness section covers privacy, property entry, and communication',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Privacy Awareness Guide'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Privacy Awareness Guide').first);
    await tester.tap(find.text('Privacy Awareness Guide').first);
    await tester.pumpAndSettle();

    expect(find.text('Privacy Awareness'), findsOneWidget);
    expect(find.text('Privacy, Entry & Communication'), findsOneWidget);
    expect(find.text('Tenant Privacy & Quiet Enjoyment'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Property Entry & Advance Notice'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Property Entry & Advance Notice'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Communication with Landlords'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Communication with Landlords'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Communication Templates'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Communication Templates'), findsOneWidget);
  });

  testWidgets('Moving out section covers notice, inspections, final payments, and returning keys',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Moving Out Guide'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('Moving Out Guide').first),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Moving Out Guide').first);
    await tester.pumpAndSettle();

    expect(find.text('Moving Out'), findsOneWidget);
    expect(find.text('Notice, Inspections & Key Handover'), findsOneWidget);
    expect(find.text('0/4'), findsOneWidget);
    expect(find.text('Notice Communication'), findsOneWidget);

    await tester.tap(find.byTooltip('Mark step done').first);
    await tester.pumpAndSettle();
    expect(find.text('1/4'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Move-Out Inspection'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Move-Out Inspection'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Final Payments & Utilities'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Final Payments & Utilities'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Returning Keys & Handover Proof'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Returning Keys & Handover Proof'), findsOneWidget);
  });

  testWidgets('Legal references section displays official government sources and links',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Legal References Guide'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('Legal References Guide').first),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Legal References Guide').first);
    await tester.pumpAndSettle();

    expect(find.text('Legal References'), findsOneWidget);
    expect(find.text('Official Government Sources'), findsOneWidget);
    expect(
      find.text('Model Tenancy Act, 2021 (Framework & Guidelines)'),
      findsOneWidget,
    );
    expect(find.text('https://mohua.gov.in'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('https://www.hud.gov'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('https://www.hud.gov'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('https://www.gov.uk/private-renting'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('https://www.gov.uk/private-renting'), findsOneWidget);
  });

  testWidgets('Search works across all legal awareness topics and opens matching topic',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    // Switch to Topics tab and search for a dedicated module + topic
    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextField).last,
      'Model Tenancy Act',
    );
    await tester.pumpAndSettle();

    expect(find.text('Legal References Guide'), findsOneWidget);
    await tester.tap(find.text('Legal References Guide'));
    await tester.pumpAndSettle();

    expect(find.text('Legal References'), findsOneWidget);
    expect(find.text('Official Government Sources'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Search for a core LegalTopic and open TopicDetailScreen
    await tester.enterText(find.byType(TextField).last, 'quiet enjoyment');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Landlord Entry Notice & Right to Quiet Enjoyment'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(
        find.text('Landlord Entry Notice & Right to Quiet Enjoyment'),
      ),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Landlord Entry Notice & Right to Quiet Enjoyment'),
      findsOneWidget,
    );
    await tester.tap(
      find.text('Landlord Entry Notice & Right to Quiet Enjoyment'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Key Legal Points (Plain English)'), findsOneWidget);
  });

  testWidgets('Bookmarks save and remove favourite topics and learning modules',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    // Go to Topics tab and bookmark both a module and a topic via search
    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, 'circuit breaker');
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Bookmark guide').first);
    await tester.pumpAndSettle();
    expect(appState.isModuleBookmarked('mod-maintenance'), isTrue);

    await tester.enterText(find.byType(TextField).last, 'habitability');
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Habitability Standards & Urgent Repairs'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byTooltip('Bookmark topic').first);
    await tester.pumpAndSettle();
    expect(appState.isBookmarked('habitability-repairs'), isTrue);
    expect(appState.totalBookmarksCount, 2);

    // Open Bookmarks tab and verify both appear
    await tester.tap(find.text('Bookmarks').last);
    await tester.pumpAndSettle();
    expect(find.text('Bookmarks (2)'), findsOneWidget);
    expect(find.text('Property Maintenance Guide'), findsOneWidget);
    expect(find.text('Habitability Standards & Urgent Repairs'), findsOneWidget);

    // Remove one bookmark and verify count updates
    await tester.tap(find.byTooltip('Remove bookmark').first);
    await tester.pumpAndSettle();
    expect(find.text('Bookmarks (1)'), findsOneWidget);

    // Clear all remaining bookmarks and verify empty state
    await tester.tap(find.text('Clear all'));
    await tester.pumpAndSettle();
    expect(find.text('Bookmarks (0)'), findsOneWidget);
    expect(find.text('No bookmarked topics yet'), findsOneWidget);
  });

  testWidgets('Learning progress tracker displays completed lessons and overall percentage',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    expect(find.text('0% overall learning progress'), findsOneWidget);

    await appState.toggleCompleted('lease-essentials');
    await appState.toggleCompleted('verbal-vs-written');
    await tester.pumpAndSettle();

    expect(find.text('20% overall learning progress'), findsOneWidget);

    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('2 of 10 lessons completed'), findsOneWidget);
    expect(find.text('20%'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('2 of 10 lessons completed'), findsOneWidget);
    expect(find.text('20%'), findsOneWidget);
    expect(find.text('Lease 2/2'), findsOneWidget);
  });

  testWidgets('Interactive rental and moving-out checklists save and reset completion status',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    final totalChecklist = kMoveInChecklist.length + kMovingOutChecklist.length;
    await tester.tap(find.text('Bookmarks').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Checklist (0/$totalChecklist)'));
    await tester.pumpAndSettle();

    expect(find.text('Rental Checklist'), findsOneWidget);
    expect(find.text('0/${kMoveInChecklist.length}'), findsOneWidget);

    await scrollAndTap(
      tester,
      find.text('Keep a fully signed & dated lease copy'),
    );
    expect(appState.isChecklistChecked('chk-signed-copy'), isTrue);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(find.text('1/${kMoveInChecklist.length}'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Moving-Out Checklist'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Moving-Out Checklist'), findsOneWidget);
    expect(find.text('0/${kMovingOutChecklist.length}'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Send written move-out notice on time'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Send written move-out notice on time'));
    await tester.pumpAndSettle();

    expect(appState.isChecklistChecked('mo-chk-written-notice'), isTrue);
    expect(appState.checklistCompletedCount, 2);
    expect(find.text('Checklist (2/$totalChecklist)'), findsOneWidget);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 1800));
    await tester.pumpAndSettle();
    expect(find.text('Checklist Progress: 2/$totalChecklist'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(appState.checklistCompletedCount, 0);
    expect(find.text('Checklist (0/$totalChecklist)'), findsOneWidget);
  });

  testWidgets('User profile displays details, quiz scores, bookmarks, and learning progress',
      (tester) async {
    final appState = await createCleanState();
    await appState.recordQuizResult(24);
    await appState.toggleBookmark('lease-essentials');
    await appState.toggleCompleted('lease-essentials');
    await appState.toggleCompleted('deposit-rules');

    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Tenant Learner'), findsOneWidget);
    expect(find.text('tenant@rentora.local'), findsOneWidget);
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('2 of 10 lessons completed'), findsOneWidget);
    expect(find.text('20%'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Quiz Scores'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Quiz Scores'), findsOneWidget);
    expect(find.text('24/30'), findsWidgets);
    expect(find.text('Best Score'), findsOneWidget);
    expect(find.text('Last Score'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Saved Bookmarks'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Saved Bookmarks'), findsOneWidget);
    expect(find.text('Reading Lease Clauses Before Signing'), findsOneWidget);

    // Edit user details and verify update
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 1000));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Sandhiya VR');
    await tester.enterText(find.byType(TextField).last, 'sandhiya@example.com');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Sandhiya VR'), findsOneWidget);
    expect(find.text('sandhiya@example.com'), findsOneWidget);
  });
}
