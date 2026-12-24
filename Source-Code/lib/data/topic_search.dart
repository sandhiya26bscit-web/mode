import 'package:material_ui/material_ui.dart';

import '../models/legal_topic.dart';
import '../screens/landlord_responsibilities_screen.dart';
import '../screens/legal_references_screen.dart';
import '../screens/moving_out_screen.dart';
import '../screens/privacy_awareness_screen.dart';
import '../screens/property_maintenance_screen.dart';
import '../screens/rent_payments_screen.dart';
import '../screens/rental_agreements_screen.dart';
import '../screens/security_deposits_screen.dart';
import '../screens/tenant_rights_screen.dart';
import 'landlord_responsibilities_data.dart';
import 'legal_references_data.dart';
import 'moving_out_data.dart';
import 'privacy_awareness_data.dart';
import 'property_maintenance_data.dart';
import 'rent_payments_data.dart';
import 'rental_agreements_data.dart';
import 'rentora_data.dart';
import 'security_deposits_data.dart';
import 'tenant_rights_data.dart';

/// Descriptor for a dedicated learning module that can be searched and opened.
class LearningModuleEntry {
  const LearningModuleEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.icon,
    required this.keywords,
    required this.screenBuilder,
  });

  final String id;
  final String title;
  final String subtitle;
  final String badge;
  final IconData icon;
  final String keywords;
  final WidgetBuilder screenBuilder;
}

/// Combined search results across core [LegalTopic] guides and dedicated modules.
class TopicSearchResults {
  const TopicSearchResults({
    required this.topics,
    required this.modules,
  });

  final List<LegalTopic> topics;
  final List<LearningModuleEntry> modules;

  bool get isEmpty => topics.isEmpty && modules.isEmpty;
  int get totalCount => topics.length + modules.length;
}

/// All dedicated learning modules indexed for search.
final List<LearningModuleEntry> kSearchableModules = [
  LearningModuleEntry(
    id: 'mod-agreements',
    title: 'Rental Agreements Guide',
    subtitle: 'Agreements, important clauses & fair-vs-risky examples',
    badge: 'Module',
    icon: Icons.description_rounded,
    keywords: [
      kAgreementOverviewText,
      for (final c in kAgreementClauses)
        '${c.title} ${c.plainMeaning} ${c.whatToCheck} ${c.practicalExample}',
      for (final e in kAgreementExamples)
        '${e.scenario} ${e.fairClause} ${e.riskyClause}',
    ].join(' '),
    screenBuilder: (_) => const RentalAgreementsScreen(),
  ),
  LearningModuleEntry(
    id: 'mod-deposits',
    title: 'Security Deposits Guide',
    subtitle: 'Deposits, refunds, deductions & payment records',
    badge: 'Module',
    icon: Icons.account_balance_wallet_rounded,
    keywords: [
      kDepositOverviewText,
      for (final s in kDepositSections)
        '${s.title} ${s.summary} ${s.keyPoints.join(' ')}',
      for (final d in kDeductionComparisons)
        '${d.item} ${d.normalWear} ${d.chargeableDamage}',
    ].join(' '),
    screenBuilder: (_) => const SecurityDepositsScreen(),
  ),
  LearningModuleEntry(
    id: 'mod-payments',
    title: 'Rent Payments Guide',
    subtitle: 'Due dates, receipts, payment methods & late fees',
    badge: 'Module',
    icon: Icons.payments_rounded,
    keywords: [
      kRentPaymentOverviewText,
      for (final s in kRentPaymentSections)
        '${s.title} ${s.summary} ${s.keyPoints.join(' ')}',
      for (final e in kPaymentRecordExamples) '${e.method} ${e.sampleNote}',
    ].join(' '),
    screenBuilder: (_) => const RentPaymentsScreen(),
  ),
  LearningModuleEntry(
    id: 'mod-tenant-rights',
    title: 'Tenant Rights Guide',
    subtitle: 'Tenant rights, responsibilities & simple examples',
    badge: 'Module',
    icon: Icons.shield_rounded,
    keywords: [
      kTenantRightsOverviewText,
      for (final r in kTenantRightsList)
        '${r.title} ${r.simpleExplanation} ${r.example}',
      for (final d in kTenantResponsibilitiesList)
        '${d.title} ${d.simpleExplanation} ${d.example}',
    ].join(' '),
    screenBuilder: (_) => const TenantRightsScreen(),
  ),
  LearningModuleEntry(
    id: 'mod-landlord',
    title: 'Landlord Responsibilities Guide',
    subtitle: 'Landlord duties, property care & maintenance',
    badge: 'Module',
    icon: Icons.home_repair_service_rounded,
    keywords: [
      kLandlordOverviewText,
      for (final d in kLandlordDutiesList)
        '${d.title} ${d.summary} ${d.details.join(' ')}',
      for (final m in kLandlordMaintenanceList)
        '${m.title} ${m.summary} ${m.details.join(' ')}',
    ].join(' '),
    screenBuilder: (_) => const LandlordResponsibilitiesScreen(),
  ),
  LearningModuleEntry(
    id: 'mod-maintenance',
    title: 'Property Maintenance Guide',
    subtitle: 'Repairs, plumbing, electrical & maintenance checklists',
    badge: 'Module',
    icon: Icons.handyman_rounded,
    keywords: [
      kMaintenanceOverviewText,
      for (final s in kMaintenanceSections)
        '${s.title} ${s.summary} ${s.actionSteps.join(' ')}',
      for (final c in kMaintenanceChecklistItems)
        '${c.area} ${c.title} ${c.detail}',
    ].join(' '),
    screenBuilder: (_) => const PropertyMaintenanceScreen(),
  ),
  LearningModuleEntry(
    id: 'mod-privacy',
    title: 'Privacy Awareness Guide',
    subtitle: 'Tenant privacy, property entry & landlord communication',
    badge: 'Module',
    icon: Icons.lock_person_rounded,
    keywords: [
      kPrivacyOverviewText,
      for (final s in kPrivacySections)
        '${s.title} ${s.summary} ${s.keyPoints.join(' ')}',
      for (final t in kCommunicationTemplates)
        '${t.situation} ${t.sampleMessage}',
    ].join(' '),
    screenBuilder: (_) => const PrivacyAwarenessScreen(),
  ),
  LearningModuleEntry(
    id: 'mod-moving-out',
    title: 'Moving Out Guide',
    subtitle: 'Notice, inspections, final payments & returning keys',
    badge: 'Module',
    icon: Icons.luggage_rounded,
    keywords: [
      kMovingOutOverviewText,
      for (final s in kMovingOutSteps)
        '${s.title} ${s.summary} ${s.checklistPoints.join(' ')}',
    ].join(' '),
    screenBuilder: (_) => const MovingOutScreen(),
  ),
  LearningModuleEntry(
    id: 'mod-legal-refs',
    title: 'Legal References Guide',
    subtitle: 'Official government portals, acts & source links',
    badge: 'Module',
    icon: Icons.account_balance_rounded,
    keywords: [
      kLegalReferencesNote,
      for (final r in kOfficialLegalReferences)
        '${r.title} ${r.sourceName} ${r.jurisdiction} ${r.summary} ${r.verifiedScope}',
    ].join(' '),
    screenBuilder: (_) => const LegalReferencesScreen(),
  ),
];

/// Searches across all [kRentoraTopics] and [kSearchableModules].
TopicSearchResults searchAllLegalAwareness(
  String query, {
  LegalCategory? selectedCategory,
}) {
  final normalized = query.trim().toLowerCase();

  final topics = kRentoraTopics.where((topic) {
    if (selectedCategory != null && topic.category != selectedCategory) {
      return false;
    }
    if (normalized.isEmpty) {
      return true;
    }
    final searchable = [
      topic.title,
      topic.summary,
      topic.category.label,
      topic.realLifeExample,
      topic.legalReference,
      ...topic.plainEnglishPoints,
      ...topic.tenantChecklist,
    ].join(' ').toLowerCase();
    return searchable.contains(normalized);
  }).toList(growable: false);

  final modules = (normalized.isEmpty || selectedCategory != null)
      ? const <LearningModuleEntry>[]
      : kSearchableModules.where((module) {
          final searchable =
              '${module.title} ${module.subtitle} ${module.keywords}'
                  .toLowerCase();
          return searchable.contains(normalized);
        }).toList(growable: false);

  return TopicSearchResults(topics: topics, modules: modules);
}
