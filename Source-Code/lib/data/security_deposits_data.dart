import 'package:material_ui/material_ui.dart';

/// Structured educational item for one aspect of security deposits.
class DepositTopicBlock {
  const DepositTopicBlock({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.keyPoints,
    required this.practicalTip,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final List<String> keyPoints;
  final String practicalTip;
}

/// Comparison item distinguishing lawful deductions from normal wear and tear.
class DeductionComparison {
  const DeductionComparison({
    required this.id,
    required this.item,
    required this.normalWear,
    required this.chargeableDamage,
  });

  final String id;
  final String item;
  final String normalWear;
  final String chargeableDamage;
}

/// Overview of refundable security deposits.
const String kDepositOverviewText =
    'A security deposit is a refundable sum held by the landlord to cover unpaid '
    'rent or actual tenant-caused damage beyond normal wear and tear. Unlike '
    'non-refundable fees or advance rent, the deposit belongs to the tenant and '
    'must be accounted for and returned when the tenancy ends.';

/// Core sections covering deposits, refunds, deductions, and payment records.
const List<DepositTopicBlock> kDepositSections = [
  DepositTopicBlock(
    id: 'dep-basics',
    title: 'Security Deposits & Caps',
    icon: Icons.account_balance_wallet_rounded,
    summary:
        'Understand how a refundable security deposit differs from advance rent or non-refundable fees.',
    keyPoints: [
      'Confirm the exact deposit amount and the word "refundable" in the written lease.',
      'Check local housing rules or standard practice on maximum deposit caps (often 1–3 months of rent).',
      'Never treat a security deposit as the final month’s rent unless agreed in writing.',
    ],
    practicalTip:
        'Practical Tip: Pay the security deposit separately from first-month rent so both amounts are clearly documented.',
  ),
  DepositTopicBlock(
    id: 'dep-refunds',
    title: 'Deposit Refunds & Inspection',
    icon: Icons.assignment_return_rounded,
    summary:
        'Protect your full refund with baseline move-in records, a joint walkthrough, and written handover proof.',
    keyPoints: [
      'Take timestamped photos and video of every room, fixture, and appliance on move-in day.',
      'Request a joint move-out walkthrough and collect a signed key-return receipt.',
      'Provide your forwarding address and bank details in writing so refund timelines start cleanly.',
    ],
    practicalTip:
        'Practical Tip: Email move-in photos to yourself and the landlord on day one to lock in an indisputable timestamp.',
  ),
  DepositTopicBlock(
    id: 'dep-deductions',
    title: 'Permitted vs. Unfair Deductions',
    icon: Icons.receipt_long_rounded,
    summary:
        'Landlords may deduct for unpaid rent or real damage—never for ordinary aging or routine upkeep.',
    keyPoints: [
      'Normal wear and tear (faded paint, minor scuffs, worn hinges) is the landlord’s cost.',
      'Actual damage deductions generally require an itemized breakdown and repair receipts or invoices.',
      'Challenge vague lump-sum withholdings in writing and attach your move-in/move-out photos.',
    ],
    practicalTip:
        'Practical Tip: Ask for itemized bills before accepting any partial refund.',
  ),
  DepositTopicBlock(
    id: 'dep-records',
    title: 'Payment Records & Receipts',
    icon: Icons.folder_copy_rounded,
    summary:
        'Maintain verifiable proof of every deposit and rent payment throughout your tenancy.',
    keyPoints: [
      'Use traceable digital transfers (UPI, bank transfer, check) with clear payment notes.',
      'If paying cash, always obtain a signed, dated receipt stating amount, purpose, and property address.',
      'Archive deposit receipts, monthly rent confirmations, and utility bills in one cloud folder.',
    ],
    practicalTip:
        'Practical Tip: Label transfers clearly, e.g. "Refundable Security Deposit - Apt 3B".',
  ),
];

/// Side-by-side examples of normal wear and tear vs. chargeable damage.
const List<DeductionComparison> kDeductionComparisons = [
  DeductionComparison(
    id: 'ded-walls',
    item: 'Walls & Paint',
    normalWear: 'Light fading from sunlight, minor scuffs, or small pinholes.',
    chargeableDamage: 'Large holes, unauthorized dark paint, or heavy stains.',
  ),
  DeductionComparison(
    id: 'ded-floors',
    item: 'Floors & Tiles',
    normalWear: 'Gradual dullness or light traffic wear in hallways.',
    chargeableDamage: 'Cracked tiles from dropped weights or deep gouges.',
  ),
  DeductionComparison(
    id: 'ded-fixtures',
    item: 'Fixtures & Appliances',
    normalWear: 'Loose cabinet hinges or worn-out washer seals from age.',
    chargeableDamage: 'Broken cabinet doors, missing remotes, or burnt countertops.',
  ),
];
