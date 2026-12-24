import 'package:material_ui/material_ui.dart';

/// Legal topic categories covered across Rentora.
enum LegalCategory {
  leaseAndAgreements(
    label: 'Lease & Agreements',
    shortLabel: 'Lease',
    icon: Icons.description_rounded,
  ),
  securityDeposits(
    label: 'Security Deposits',
    shortLabel: 'Deposits',
    icon: Icons.account_balance_wallet_rounded,
  ),
  rentAndIncreases(
    label: 'Rent & Increases',
    shortLabel: 'Rent',
    icon: Icons.receipt_long_rounded,
  ),
  repairsAndPrivacy(
    label: 'Repairs & Privacy',
    shortLabel: 'Repairs',
    icon: Icons.home_repair_service_rounded,
  ),
  noticeAndEviction(
    label: 'Notice & Eviction',
    shortLabel: 'Notice',
    icon: Icons.gavel_rounded,
  );

  const LegalCategory({
    required this.label,
    required this.shortLabel,
    required this.icon,
  });

  final String label;
  final String shortLabel;
  final IconData icon;
}

/// An educational tenant-awareness lesson with plain-English guidance.
class LegalTopic {
  const LegalTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.plainEnglishPoints,
    required this.realLifeExample,
    required this.tenantChecklist,
    required this.legalReference,
    required this.readMinutes,
  });

  final String id;
  final String title;
  final LegalCategory category;
  final String summary;
  final List<String> plainEnglishPoints;
  final String realLifeExample;
  final List<String> tenantChecklist;
  final String legalReference;
  final int readMinutes;
}

/// A scenario-based multiple-choice question tied to a legal topic.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.topicId,
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String topicId;
  final LegalCategory category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// A concise glossary/quick-reference card for rapid lookup.
class QuickReferenceItem {
  const QuickReferenceItem({
    required this.id,
    required this.term,
    required this.category,
    required this.plainMeaning,
    required this.keyTakeaway,
  });

  final String id;
  final String term;
  final LegalCategory category;
  final String plainMeaning;
  final String keyTakeaway;
}

/// An actionable tenant checklist item persisted locally.
class LeaseChecklistItem {
  const LeaseChecklistItem({
    required this.id,
    required this.stage,
    required this.title,
    required this.detail,
  });

  final String id;
  final String stage;
  final String title;
  final String detail;
}
