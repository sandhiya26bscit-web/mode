import 'package:material_ui/material_ui.dart';

/// An important rental agreement clause with plain-English guidance and a practical example.
class AgreementClause {
  const AgreementClause({
    required this.id,
    required this.title,
    required this.icon,
    required this.plainMeaning,
    required this.whatToCheck,
    required this.practicalExample,
  });

  final String id;
  final String title;
  final IconData icon;
  final String plainMeaning;
  final String whatToCheck;
  final String practicalExample;
}

/// A side-by-side practical comparison between a fair clause and a risky clause.
class AgreementComparisonExample {
  const AgreementComparisonExample({
    required this.id,
    required this.scenario,
    required this.fairClause,
    required this.riskyClause,
    required this.whyItMatters,
  });

  final String id;
  final String scenario;
  final String fairClause;
  final String riskyClause;
  final String whyItMatters;
}

/// Plain-English overview of what a rental agreement is and its common types.
const String kAgreementOverviewText =
    'A rental agreement (lease) is a legally binding written contract between a '
    'landlord and a tenant setting out rent, duration, deposit rules, repair duties, '
    'and notice requirements. Fixed-term leases lock in rent and occupancy for a set '
    'period (such as 11 or 12 months), while month-to-month agreements renew each '
    'month until either party gives written notice.';

/// Six essential clauses every tenant should inspect before signing a lease.
const List<AgreementClause> kAgreementClauses = [
  AgreementClause(
    id: 'clause-rent-due',
    title: 'Rent Amount, Due Date & Late Fees',
    icon: Icons.payments_rounded,
    plainMeaning:
        'States the exact monthly rent, payment method, due date, grace period, and any late fee.',
    whatToCheck:
        'Confirm whether a 3–5 day grace period applies and ensure late fees are fixed and reasonable.',
    practicalExample:
        'Example: Rent of ₹18,000 is due by the 5th of each month via bank transfer, with a 5-day grace period before a capped ₹500 late fee applies.',
  ),
  AgreementClause(
    id: 'clause-deposit',
    title: 'Security Deposit & Refund Timeline',
    icon: Icons.account_balance_wallet_rounded,
    plainMeaning:
        'Defines the refundable deposit amount, what counts as damage vs. normal wear and tear, and when it must be returned.',
    whatToCheck:
        'Ensure the deposit is labeled "refundable" and requires an itemized bill for any deduction.',
    practicalExample:
        'Example: A ₹36,000 refundable deposit must be returned within 15–30 days of key handover, minus only unpaid rent or documented damage beyond normal wear.',
  ),
  AgreementClause(
    id: 'clause-term-lockin',
    title: 'Lease Duration, Lock-In & Renewal',
    icon: Icons.event_repeat_rounded,
    plainMeaning:
        'Specifies start/end dates, whether a lock-in period restricts early exit, and how renewal works.',
    whatToCheck:
        'Check if lock-in rules apply equally to both parties and whether auto-renewal requires advance opt-out notice.',
    practicalExample:
        'Example: On a 12-month lease with a 3-month lock-in, leaving in month 2 forfeits 1 month of rent unless both sides agree in writing on a replacement tenant.',
  ),
  AgreementClause(
    id: 'clause-utilities-repairs',
    title: 'Utilities, Maintenance & Repairs',
    icon: Icons.home_repair_service_rounded,
    plainMeaning:
        'Clarifies who pays water, electricity, internet, and society dues, and who handles structural vs. minor repairs.',
    whatToCheck:
        'List included utilities explicitly and confirm landlord responsibility for plumbing, wiring, and roof leaks.',
    practicalExample:
        'Example: Tenant pays metered electricity and internet; landlord covers building maintenance and major plumbing or appliance breakdowns not caused by misuse.',
  ),
  AgreementClause(
    id: 'clause-entry-privacy',
    title: 'Landlord Entry Notice & Privacy',
    icon: Icons.lock_clock_rounded,
    plainMeaning:
        'Protects your quiet enjoyment by requiring advance notice before routine inspections or repairs.',
    whatToCheck:
        'Look for at least 24–48 hours written notice during daytime hours, with immediate entry limited to true emergencies.',
    practicalExample:
        'Example: Before bringing a plumber or prospective tenant, the landlord messages 24 hours ahead to confirm a daytime slot rather than using a spare key unannounced.',
  ),
  AgreementClause(
    id: 'clause-notice-sublet',
    title: 'Notice to Vacate & Subletting Rules',
    icon: Icons.assignment_turned_in_rounded,
    plainMeaning:
        'Sets how many days of written notice are needed to end the tenancy and whether roommates or sublets are allowed.',
    whatToCheck:
        'Verify the exact notice window (e.g., 30 days) and the accepted delivery method (email or signed letter).',
    practicalExample:
        'Example: Emailing written move-out notice 30 days before the final month ends satisfies the contract and prevents an extra month of holdover rent.',
  ),
];

/// Practical fair-vs-risky clause comparisons for quick learning.
const List<AgreementComparisonExample> kAgreementExamples = [
  AgreementComparisonExample(
    id: 'ex-painting',
    scenario: 'Move-Out Painting & Wear',
    fairClause:
        'Tenant returns the unit in clean condition, ordinary wear and tear excepted.',
    riskyClause:
        'Full repainting cost will be deducted from the security deposit regardless of condition.',
    whyItMatters:
        'Blanket repainting deductions shift routine landlord upkeep onto the tenant even after careful use.',
  ),
  AgreementComparisonExample(
    id: 'ex-entry',
    scenario: 'Property Inspections',
    fairClause:
        'Landlord may enter for repairs or inspections with at least 24 hours written notice, except in emergencies.',
    riskyClause:
        'Landlord may enter the premises at any time without notice for any reason.',
    whyItMatters:
        'Unrestricted entry clauses undermine tenant privacy and quiet enjoyment.',
  ),
  AgreementComparisonExample(
    id: 'ex-exit',
    scenario: 'Notice & Lock-In',
    fairClause:
        'After the initial 3-month lock-in, either party may terminate with 30 days written notice.',
    riskyClause:
        'Tenant cannot exit for 12 months under any circumstances, while landlord may terminate on 7 days notice.',
    whyItMatters:
        'One-sided termination rights expose tenants to sudden displacement while locking in their liability.',
  ),
];
