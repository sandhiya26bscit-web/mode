import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rentora/data/rentora_data.dart';
import 'package:rentora/main.dart';
import 'package:rentora/models/legal_topic.dart';
import 'package:rentora/state/app_state.dart';

void main() {
  Future<AppState> createCleanState() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    return AppState.load();
  }

  testWidgets(
      'Interactive quiz flow: filter, answer feedback, explanations, score, and retake',
      (tester) async {
    final appState = await createCleanState();
    await tester.pumpWidget(RentoraApp(appState: appState));
    await tester.pumpAndSettle();

    // Navigate to Quiz tab.
    await tester.tap(find.text('Quiz').last);
    await tester.pumpAndSettle();

    expect(find.text('Test Key Tenant Concepts'), findsOneWidget);
    expect(find.text('All Topics (${kRentoraQuizQuestions.length})'), findsOneWidget);
    expect(
      find.text('Start Quiz (${kRentoraQuizQuestions.length} Questions)'),
      findsOneWidget,
    );

    // Filter to Lease Agreements category (6 questions).
    final leaseChip = find.widgetWithText(
      FilterChip,
      LegalCategory.leaseAndAgreements.shortLabel,
    );
    await tester.scrollUntilVisible(
      leaseChip,
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(leaseChip);
    await tester.pumpAndSettle();

    final leaseQuestions = kRentoraQuizQuestions
        .where((q) => q.category == LegalCategory.leaseAndAgreements)
        .toList(growable: false);
    expect(leaseQuestions.length, 6);

    final startButton =
        find.text('Start Quiz (${leaseQuestions.length} Questions)');
    await tester.scrollUntilVisible(
      startButton,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(startButton);
    await tester.pumpAndSettle();

    // Answer all 6 questions: first 4 correct, last 2 wrong.
    for (var i = 0; i < leaseQuestions.length; i++) {
      final q = leaseQuestions[i];
      final pickCorrect = i < 4;
      final optionIndex = pickCorrect
          ? q.correctIndex
          : (q.correctIndex + 1) % q.options.length;

      expect(
        find.text('Question ${i + 1} of ${leaseQuestions.length}'),
        findsOneWidget,
      );
      expect(find.text(q.question), findsOneWidget);

      final optionFinder = find.text(q.options[optionIndex]);
      await tester.scrollUntilVisible(
        optionFinder,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(optionFinder);
      await tester.pumpAndSettle();

      final feedbackTitle =
          pickCorrect ? 'Correct' : 'Not quite — here is why:';
      await tester.scrollUntilVisible(
        find.text(feedbackTitle),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(feedbackTitle), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text(q.explanation),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(q.explanation), findsOneWidget);

      final nextLabel = i + 1 < leaseQuestions.length
          ? 'Next Question'
          : 'See Results';
      await tester.scrollUntilVisible(
        find.text(nextLabel),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text(nextLabel));
      await tester.pumpAndSettle();
    }

    // Summary screen and persisted state verification.
    expect(find.text('Quiz Complete'), findsOneWidget);
    expect(find.text('4 / 6 (67%)'), findsOneWidget);
    expect(appState.quizAttempts, 1);
    expect(appState.bestQuizScore, 4);
    expect(appState.lastQuizScore, 4);

    // Return to overview and verify updated stats.
    await tester.scrollUntilVisible(
      find.text('Back to Quiz Overview'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Back to Quiz Overview'));
    await tester.pumpAndSettle();

    expect(find.text('4/${kRentoraQuizQuestions.length}'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });
}
