import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rentora/data/landlord_responsibilities_data.dart';
import 'package:rentora/data/legal_references_data.dart';
import 'package:rentora/data/moving_out_data.dart';
import 'package:rentora/data/privacy_awareness_data.dart';
import 'package:rentora/data/property_maintenance_data.dart';
import 'package:rentora/data/rent_payments_data.dart';
import 'package:rentora/data/rental_agreements_data.dart';
import 'package:rentora/data/rentora_data.dart';
import 'package:rentora/data/topic_search.dart';
import 'package:rentora/data/security_deposits_data.dart';
import 'package:rentora/data/tenant_rights_data.dart';
import 'package:rentora/models/legal_topic.dart';
import 'package:rentora/state/app_state.dart';

void main() {
  group('Rentora dataset integrity', () {
    test('topics cover all categories with unique IDs and full details', () {
      final ids = kRentoraTopics.map((t) => t.id).toSet();
      expect(ids.length, kRentoraTopics.length);

      final coveredCategories = kRentoraTopics.map((t) => t.category).toSet();
      expect(coveredCategories, LegalCategory.values.toSet());

      for (final topic in kRentoraTopics) {
        expect(topic.title.trim(), isNotEmpty);
        expect(topic.summary.trim(), isNotEmpty);
        expect(topic.plainEnglishPoints, isNotEmpty);
        expect(topic.realLifeExample.trim(), isNotEmpty);
        expect(topic.tenantChecklist, isNotEmpty);
        expect(topic.legalReference.trim(), isNotEmpty);
        expect(topic.readMinutes, greaterThan(0));
      }
    });

    test('quiz questions reference valid topics and valid option indexes', () {
      final topicIds = kRentoraTopics.map((t) => t.id).toSet();
      final questionIds = kRentoraQuizQuestions.map((q) => q.id).toSet();
      expect(questionIds.length, kRentoraQuizQuestions.length);
      expect(kRentoraQuizQuestions.length, greaterThanOrEqualTo(30));

      for (final category in LegalCategory.values) {
        final count =
            kRentoraQuizQuestions.where((q) => q.category == category).length;
        expect(count, greaterThanOrEqualTo(6));
      }

      for (final q in kRentoraQuizQuestions) {
        expect(topicIds.contains(q.topicId), isTrue);
        expect(q.options.length, greaterThanOrEqualTo(4));
        expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
        expect(q.explanation.trim(), isNotEmpty);
      }
    });

    test('quick references and checklist items have unique IDs', () {
      expect(
        kQuickReferences.map((r) => r.id).toSet().length,
        kQuickReferences.length,
      );
      expect(
        kMoveInChecklist.map((c) => c.id).toSet().length,
        kMoveInChecklist.length,
      );
      expect(
        kMovingOutChecklist.map((c) => c.id).toSet().length,
        kMovingOutChecklist.length,
      );
      final combinedIds = {
        ...kMoveInChecklist.map((c) => c.id),
        ...kMovingOutChecklist.map((c) => c.id),
      };
      expect(
        combinedIds.length,
        kMoveInChecklist.length + kMovingOutChecklist.length,
      );
    });

    test('rental agreements module has clauses and practical examples', () {
      expect(kAgreementOverviewText.trim(), isNotEmpty);
      expect(
        kAgreementClauses.map((c) => c.id).toSet().length,
        kAgreementClauses.length,
      );
      expect(kAgreementClauses.length, greaterThanOrEqualTo(5));
      for (final clause in kAgreementClauses) {
        expect(clause.title.trim(), isNotEmpty);
        expect(clause.plainMeaning.trim(), isNotEmpty);
        expect(clause.whatToCheck.trim(), isNotEmpty);
        expect(clause.practicalExample.trim(), isNotEmpty);
      }

      expect(
        kAgreementExamples.map((e) => e.id).toSet().length,
        kAgreementExamples.length,
      );
      for (final example in kAgreementExamples) {
        expect(example.fairClause.trim(), isNotEmpty);
        expect(example.riskyClause.trim(), isNotEmpty);
        expect(example.whyItMatters.trim(), isNotEmpty);
      }
    });

    test('security deposits module covers deposits, refunds, deductions, and records', () {
      expect(kDepositOverviewText.trim(), isNotEmpty);
      expect(
        kDepositSections.map((s) => s.id).toSet().length,
        kDepositSections.length,
      );
      expect(kDepositSections.length, 4);
      for (final section in kDepositSections) {
        expect(section.title.trim(), isNotEmpty);
        expect(section.summary.trim(), isNotEmpty);
        expect(section.keyPoints, isNotEmpty);
        expect(section.practicalTip.trim(), isNotEmpty);
      }

      expect(
        kDeductionComparisons.map((d) => d.id).toSet().length,
        kDeductionComparisons.length,
      );
      for (final item in kDeductionComparisons) {
        expect(item.normalWear.trim(), isNotEmpty);
        expect(item.chargeableDamage.trim(), isNotEmpty);
      }
    });

    test('rent payments module covers due dates, receipts, methods, and late payments', () {
      expect(kRentPaymentOverviewText.trim(), isNotEmpty);
      expect(
        kRentPaymentSections.map((s) => s.id).toSet().length,
        kRentPaymentSections.length,
      );
      expect(kRentPaymentSections.length, 4);
      for (final section in kRentPaymentSections) {
        expect(section.title.trim(), isNotEmpty);
        expect(section.summary.trim(), isNotEmpty);
        expect(section.keyPoints, isNotEmpty);
        expect(section.practicalTip.trim(), isNotEmpty);
      }

      expect(
        kPaymentRecordExamples.map((e) => e.id).toSet().length,
        kPaymentRecordExamples.length,
      );
      for (final example in kPaymentRecordExamples) {
        expect(example.method.trim(), isNotEmpty);
        expect(example.sampleNote.trim(), isNotEmpty);
        expect(example.whyItHelps.trim(), isNotEmpty);
      }
    });

    test('tenant rights module covers rights, responsibilities, and examples', () {
      expect(kTenantRightsOverviewText.trim(), isNotEmpty);
      expect(
        kTenantRightsList.map((r) => r.id).toSet().length,
        kTenantRightsList.length,
      );
      expect(kTenantRightsList.length, 4);
      for (final right in kTenantRightsList) {
        expect(right.title.trim(), isNotEmpty);
        expect(right.simpleExplanation.trim(), isNotEmpty);
        expect(right.example.trim(), isNotEmpty);
      }

      expect(
        kTenantResponsibilitiesList.map((r) => r.id).toSet().length,
        kTenantResponsibilitiesList.length,
      );
      expect(kTenantResponsibilitiesList.length, 4);
      for (final duty in kTenantResponsibilitiesList) {
        expect(duty.title.trim(), isNotEmpty);
        expect(duty.simpleExplanation.trim(), isNotEmpty);
        expect(duty.example.trim(), isNotEmpty);
      }
    });

    test('landlord responsibilities module covers duties, property care, and maintenance', () {
      expect(kLandlordOverviewText.trim(), isNotEmpty);
      expect(
        kLandlordDutiesList.map((d) => d.id).toSet().length,
        kLandlordDutiesList.length,
      );
      expect(kLandlordDutiesList.length, 3);
      for (final duty in kLandlordDutiesList) {
        expect(duty.title.trim(), isNotEmpty);
        expect(duty.summary.trim(), isNotEmpty);
        expect(duty.details, isNotEmpty);
        expect(duty.example.trim(), isNotEmpty);
      }

      expect(
        kLandlordMaintenanceList.map((m) => m.id).toSet().length,
        kLandlordMaintenanceList.length,
      );
      expect(kLandlordMaintenanceList.length, 3);
      for (final item in kLandlordMaintenanceList) {
        expect(item.title.trim(), isNotEmpty);
        expect(item.summary.trim(), isNotEmpty);
        expect(item.details, isNotEmpty);
        expect(item.example.trim(), isNotEmpty);
      }
    });

    test('property maintenance module covers repairs, plumbing, electrical, and checklists', () {
      expect(kMaintenanceOverviewText.trim(), isNotEmpty);
      expect(
        kMaintenanceSections.map((s) => s.id).toSet().length,
        kMaintenanceSections.length,
      );
      expect(kMaintenanceSections.length, 3);
      for (final section in kMaintenanceSections) {
        expect(section.title.trim(), isNotEmpty);
        expect(section.summary.trim(), isNotEmpty);
        expect(section.actionSteps, isNotEmpty);
        expect(section.urgencyNote.trim(), isNotEmpty);
      }

      expect(
        kMaintenanceChecklistItems.map((c) => c.id).toSet().length,
        kMaintenanceChecklistItems.length,
      );
      expect(kMaintenanceChecklistItems.length, 5);
      for (final item in kMaintenanceChecklistItems) {
        expect(item.area.trim(), isNotEmpty);
        expect(item.title.trim(), isNotEmpty);
        expect(item.detail.trim(), isNotEmpty);
      }
    });

    test('privacy awareness module covers privacy, entry, and landlord communication', () {
      expect(kPrivacyOverviewText.trim(), isNotEmpty);
      expect(
        kPrivacySections.map((s) => s.id).toSet().length,
        kPrivacySections.length,
      );
      expect(kPrivacySections.length, 3);
      for (final section in kPrivacySections) {
        expect(section.title.trim(), isNotEmpty);
        expect(section.summary.trim(), isNotEmpty);
        expect(section.keyPoints, isNotEmpty);
        expect(section.practicalTip.trim(), isNotEmpty);
      }

      expect(
        kCommunicationTemplates.map((t) => t.id).toSet().length,
        kCommunicationTemplates.length,
      );
      for (final template in kCommunicationTemplates) {
        expect(template.situation.trim(), isNotEmpty);
        expect(template.sampleMessage.trim(), isNotEmpty);
        expect(template.whyItWorks.trim(), isNotEmpty);
      }
    });

    test('moving out module covers notice, inspections, final payments, and returning keys', () {
      expect(kMovingOutOverviewText.trim(), isNotEmpty);
      expect(
        kMovingOutSteps.map((s) => s.id).toSet().length,
        kMovingOutSteps.length,
      );
      expect(kMovingOutSteps.length, 4);
      for (var i = 0; i < kMovingOutSteps.length; i++) {
        final step = kMovingOutSteps[i];
        expect(step.stepNumber, i + 1);
        expect(step.title.trim(), isNotEmpty);
        expect(step.summary.trim(), isNotEmpty);
        expect(step.checklistPoints, isNotEmpty);
        expect(step.practicalTip.trim(), isNotEmpty);
      }
    });

    test('official government legal references include valid sources and https URLs', () {
      expect(kLegalReferencesNote.trim(), isNotEmpty);
      expect(
        kOfficialLegalReferences.map((r) => r.id).toSet().length,
        kOfficialLegalReferences.length,
      );
      expect(kOfficialLegalReferences.length, greaterThanOrEqualTo(4));
      for (final ref in kOfficialLegalReferences) {
        expect(ref.title.trim(), isNotEmpty);
        expect(ref.sourceName.trim(), isNotEmpty);
        expect(ref.jurisdiction.trim(), isNotEmpty);
        expect(ref.url.startsWith('https://'), isTrue);
        expect(ref.summary.trim(), isNotEmpty);
        expect(ref.verifiedScope.trim(), isNotEmpty);
      }
    });

    test('searchAllLegalAwareness finds matching topics and modules across all content', () {
      final all = searchAllLegalAwareness('');
      expect(all.topics.length, kRentoraTopics.length);
      expect(all.modules, isEmpty);

      final plumbing = searchAllLegalAwareness('plumbing');
      expect(plumbing.modules.any((m) => m.id == 'mod-maintenance'), isTrue);
      expect(plumbing.topics.any((t) => t.id == 'habitability-repairs'), isTrue);

      final mta = searchAllLegalAwareness('Model Tenancy Act');
      expect(mta.modules.any((m) => m.id == 'mod-legal-refs'), isTrue);

      final empty = searchAllLegalAwareness('nonexistent-xyz-topic');
      expect(empty.isEmpty, isTrue);
    });
  });

  group('AppState local persistence', () {
    setUp(() {
      SharedPreferences.setMockInitialValues(<String, Object>{});
    });

    test('persists bookmarks, completions, checklist, quiz stats, and theme',
        () async {
      final state = await AppState.load();
      expect(state.completedCount, 0);
      expect(state.bookmarkedTopics, isEmpty);
      expect(state.bestQuizScore, 0);
      expect(state.quizAttempts, 0);

      await state.toggleBookmark('lease-essentials');
      await state.toggleCompleted('lease-essentials');
      await state.toggleChecklistItem('chk-photos');
      await state.recordQuizResult(8);
      await state.recordQuizResult(5);
      await state.toggleTheme(Brightness.light);

      expect(state.isBookmarked('lease-essentials'), isTrue);
      expect(state.isCompleted('lease-essentials'), isTrue);
      expect(state.isChecklistChecked('chk-photos'), isTrue);
      expect(state.bestQuizScore, 8);
      expect(state.lastQuizScore, 5);
      expect(state.quizAttempts, 2);
      expect(state.themeMode, ThemeMode.dark);

      final reloaded = await AppState.load();
      expect(reloaded.isBookmarked('lease-essentials'), isTrue);
      expect(reloaded.isCompleted('lease-essentials'), isTrue);
      expect(reloaded.isChecklistChecked('chk-photos'), isTrue);
      expect(reloaded.bestQuizScore, 8);
      expect(reloaded.lastQuizScore, 5);
      expect(reloaded.quizAttempts, 2);
      expect(reloaded.themeMode, ThemeMode.dark);

      await reloaded.resetProgress();
      expect(reloaded.completedCount, 0);
      expect(reloaded.bookmarkedTopics, isEmpty);
      expect(reloaded.bookmarkedModules, isEmpty);
      expect(reloaded.totalBookmarksCount, 0);
      expect(reloaded.checklistCompletedCount, 0);
      expect(reloaded.bestQuizScore, 0);
      expect(reloaded.quizAttempts, 0);
      expect(reloaded.themeMode, ThemeMode.dark);
    });

    test('saves, reloads, removes, and clears topic and module bookmarks',
        () async {
      final state = await AppState.load();
      expect(state.totalBookmarksCount, 0);

      await state.toggleBookmark('lease-essentials');
      await state.toggleModuleBookmark('mod-deposits');
      expect(state.isBookmarked('lease-essentials'), isTrue);
      expect(state.isModuleBookmarked('mod-deposits'), isTrue);
      expect(state.totalBookmarksCount, 2);
      expect(state.bookmarkedModules.single.id, 'mod-deposits');

      final reloaded = await AppState.load();
      expect(reloaded.totalBookmarksCount, 2);
      expect(reloaded.isBookmarked('lease-essentials'), isTrue);
      expect(reloaded.isModuleBookmarked('mod-deposits'), isTrue);

      await reloaded.toggleModuleBookmark('mod-deposits');
      expect(reloaded.isModuleBookmarked('mod-deposits'), isFalse);
      expect(reloaded.totalBookmarksCount, 1);

      await reloaded.clearAllBookmarks();
      expect(reloaded.totalBookmarksCount, 0);
      expect(reloaded.bookmarkedTopics, isEmpty);
      expect(reloaded.bookmarkedModules, isEmpty);
    });

    test('tracks completed lessons, overall percentage, and category progress',
        () async {
      final state = await AppState.load();
      expect(state.completedCount, 0);
      expect(state.progressPercentage, 0);
      expect(state.completedCountForCategory(LegalCategory.leaseAndAgreements), 0);
      expect(state.totalCountForCategory(LegalCategory.leaseAndAgreements), 2);

      await state.toggleCompleted('lease-essentials');
      expect(state.completedCount, 1);
      expect(state.progressPercentage, 10);
      expect(state.completedCountForCategory(LegalCategory.leaseAndAgreements), 1);

      await state.toggleCompleted('verbal-vs-written');
      expect(state.completedCount, 2);
      expect(state.progressPercentage, 20);
      expect(state.completedCountForCategory(LegalCategory.leaseAndAgreements), 2);

      await state.toggleCompleted('lease-essentials');
      expect(state.completedCount, 1);
      expect(state.progressPercentage, 10);
    });

    test('saves, reloads, and resets rental and moving-out checklists',
        () async {
      final state = await AppState.load();
      expect(state.totalChecklistCount, 14);
      expect(state.checklistCompletedCount, 0);
      expect(state.rentalChecklistCompletedCount, 0);
      expect(state.movingOutChecklistCompletedCount, 0);

      await state.toggleChecklistItem('chk-signed-copy');
      await state.toggleChecklistItem('mo-chk-written-notice');
      expect(state.rentalChecklistCompletedCount, 1);
      expect(state.movingOutChecklistCompletedCount, 1);
      expect(state.checklistCompletedCount, 2);

      final reloaded = await AppState.load();
      expect(reloaded.isChecklistChecked('chk-signed-copy'), isTrue);
      expect(reloaded.isChecklistChecked('mo-chk-written-notice'), isTrue);
      expect(reloaded.checklistCompletedCount, 2);

      await reloaded.clearChecklist();
      expect(reloaded.checklistCompletedCount, 0);
      expect(reloaded.rentalChecklistCompletedCount, 0);
      expect(reloaded.movingOutChecklistCompletedCount, 0);
    });

    test('persists user profile name and email locally', () async {
      final state = await AppState.load();
      expect(state.userName, 'Tenant Learner');
      expect(state.userEmail, 'tenant@rentora.local');

      await state.updateUserProfile(
        name: 'Sandhiya VR',
        email: 'sandhiya@example.com',
      );
      expect(state.userName, 'Sandhiya VR');
      expect(state.userEmail, 'sandhiya@example.com');

      final reloaded = await AppState.load();
      expect(reloaded.userName, 'Sandhiya VR');
      expect(reloaded.userEmail, 'sandhiya@example.com');

      await reloaded.updateUserProfile(name: '   ', email: '');
      expect(reloaded.userName, 'Tenant Learner');
      expect(reloaded.userEmail, 'tenant@rentora.local');
    });
  });
}
