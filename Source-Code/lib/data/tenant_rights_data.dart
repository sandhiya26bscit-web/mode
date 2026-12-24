import 'package:material_ui/material_ui.dart';

/// A simple-language tenant right or responsibility with a real-life example.
class TenantRightItem {
  const TenantRightItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.simpleExplanation,
    required this.example,
  });

  final String id;
  final String title;
  final IconData icon;
  final String simpleExplanation;
  final String example;
}

/// Plain-English overview of balanced tenant rights and responsibilities.
const String kTenantRightsOverviewText =
    'A healthy tenancy balances clear protections with clear duties. Knowing '
    'your basic rights—like privacy, a safe home, and fair notice—alongside '
    'your responsibilities helps prevent misunderstandings and resolve issues calmly.';

/// Core tenant rights explained in simple language with examples.
const List<TenantRightItem> kTenantRightsList = [
  TenantRightItem(
    id: 'right-habitable',
    title: 'Safe & Habitable Living Conditions',
    icon: Icons.home_repair_service_rounded,
    simpleExplanation:
        'Your home must be safe, weatherproof, and have working water, electricity, plumbing, and secure locks.',
    example:
        'Example: If the main water pipe leaks or the front door lock breaks, the landlord is responsible for fixing essential systems promptly after you report it.',
  ),
  TenantRightItem(
    id: 'right-privacy',
    title: 'Privacy & Advance Notice Before Entry',
    icon: Icons.lock_clock_rounded,
    simpleExplanation:
        'You have the right to peaceful use of your home without unannounced landlord drop-ins.',
    example:
        'Example: For routine inspections or showing the flat, the landlord should give 24–48 hours advance notice—immediate entry is only for real emergencies like a fire or burst pipe.',
  ),
  TenantRightItem(
    id: 'right-no-lockout',
    title: 'Protection Against Illegal Lockouts',
    icon: Icons.gavel_rounded,
    simpleExplanation:
        'A landlord cannot change locks, remove your belongings, or cut off water and power without a formal court order.',
    example:
        'Example: Even if rent is a few days late, shutting off electricity to force a tenant out is unlawful; disputes must follow written notice and legal process.',
  ),
  TenantRightItem(
    id: 'right-fair-deposit',
    title: 'Fair Deposit Return & Written Terms',
    icon: Icons.account_balance_wallet_rounded,
    simpleExplanation:
        'You are entitled to a written lease, rent receipts, and your refundable deposit back minus only unpaid rent or actual damage.',
    example:
        'Example: Ordinary paint fading after two years is normal wear and tear, so it should not be deducted from your security deposit.',
  ),
];

/// Core tenant responsibilities explained in simple language with examples.
const List<TenantRightItem> kTenantResponsibilitiesList = [
  TenantRightItem(
    id: 'resp-rent-on-time',
    title: 'Pay Rent & Agreed Bills on Time',
    icon: Icons.payments_rounded,
    simpleExplanation:
        'Pay your rent and any tenant-assigned utility bills by the agreed due date using traceable methods.',
    example:
        'Example: Sending rent via bank transfer before the 5th of each month and saving the transaction receipt keeps your payment record clean.',
  ),
  TenantRightItem(
    id: 'resp-care-property',
    title: 'Care for the Home & Report Issues Early',
    icon: Icons.cleaning_services_rounded,
    simpleExplanation:
        'Keep the home reasonably clean, avoid causing damage, and report leaks or electrical faults as soon as you spot them.',
    example:
        'Example: Messaging your landlord with a photo the same day a sink starts dripping prevents cabinet water damage that you might otherwise be blamed for.',
  ),
  TenantRightItem(
    id: 'resp-rules',
    title: 'Respect Neighbors & Lease Rules',
    icon: Icons.groups_rounded,
    simpleExplanation:
        'Avoid disturbing neighbors and follow agreed rules on pets, subletting, or structural changes.',
    example:
        'Example: Asking for written permission before bringing in a new roommate or drilling wall mounts keeps you compliant with your lease.',
  ),
  TenantRightItem(
    id: 'resp-notice',
    title: 'Give Written Notice Before Moving Out',
    icon: Icons.mark_email_read_rounded,
    simpleExplanation:
        'Notify your landlord in writing within the lease’s notice window and return all keys on handover day.',
    example:
        'Example: Emailing your 30-day move-out notice on time and getting a signed key-return receipt ensures a smooth deposit refund.',
  ),
];
