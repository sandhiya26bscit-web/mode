import 'package:material_ui/material_ui.dart';

/// Structured educational block covering one aspect of rent payments.
class RentPaymentBlock {
  const RentPaymentBlock({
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

/// Sample payment-reference or receipt format for clear tenant records.
class PaymentRecordExample {
  const PaymentRecordExample({
    required this.id,
    required this.method,
    required this.sampleNote,
    required this.whyItHelps,
  });

  final String id;
  final String method;
  final String sampleNote;
  final String whyItHelps;
}

/// Overview of rent payment rights and documentation.
const String kRentPaymentOverviewText =
    'Clear rent payment habits protect both tenant and landlord. Knowing your '
    'due date, using traceable payment methods, keeping signed receipts, and '
    'understanding late-fee rules help prevent billing disputes and protect your tenancy.';

/// Four core sections covering due dates, receipts, payment methods, and late payments.
const List<RentPaymentBlock> kRentPaymentSections = [
  RentPaymentBlock(
    id: 'rent-due-dates',
    title: 'Due Dates & Grace Periods',
    icon: Icons.calendar_today_rounded,
    summary:
        'Verify the exact monthly due date and whether your agreement grants a grace period.',
    keyPoints: [
      'Check the lease for the monthly due date (commonly the 1st or 5th of each month).',
      'Look for a grace period (often 3–5 days) before any late charge applies.',
      'If a due date falls on a bank holiday or weekend, send digital transfers a day early to avoid delays.',
    ],
    practicalTip:
        'Practical Tip: Set a recurring calendar alert 2 days before the due date.',
  ),
  RentPaymentBlock(
    id: 'rent-receipts',
    title: 'Rent Receipts & Proof',
    icon: Icons.receipt_long_rounded,
    summary:
        'Every rent payment should leave a dated, verifiable record showing the month and unit covered.',
    keyPoints: [
      'A complete receipt lists the date paid, amount, rental month, property address, and landlord signature.',
      'Digital bank/UPI confirmations count as strong proof when paired with a clear payment note.',
      'Keep all monthly receipts in one folder for tax deductions, address proof, or dispute resolution.',
    ],
    practicalTip:
        'Practical Tip: Never hand over cash rent without receiving a signed, dated receipt on the spot.',
  ),
  RentPaymentBlock(
    id: 'rent-methods',
    title: 'Payment Methods & Safety',
    icon: Icons.account_balance_rounded,
    summary:
        'Prefer traceable channels over unrecorded cash so payment history is never in doubt.',
    keyPoints: [
      'Use bank transfer (NEFT/IMPS), UPI, or crossed checks payable to the named landlord.',
      'Verify the landlord’s bank account or UPI ID matches the person named in your signed lease.',
      'Avoid sending rent to third-party accounts without written authorization from the landlord.',
    ],
    practicalTip:
        'Practical Tip: Add the rental month and apartment number in every transfer remark.',
  ),
  RentPaymentBlock(
    id: 'rent-late-fees',
    title: 'Late Payments & Fee Rules',
    icon: Icons.schedule_send_rounded,
    summary:
        'Late charges generally must be stated in the written lease and remain reasonable.',
    keyPoints: [
      'Unwritten or arbitrary late penalties are difficult to enforce and should be clarified in writing.',
      'If an unexpected delay occurs, notify the landlord in writing before the due date with a firm payment date.',
      'Repeated late payments can trigger a formal cure-or-quit notice, so communicate early.',
    ],
    practicalTip:
        'Practical Tip: Keep written confirmation if a landlord agrees to waive a late fee for one month.',
  ),
];

/// Practical examples of clear payment notes and receipt records.
const List<PaymentRecordExample> kPaymentRecordExamples = [
  PaymentRecordExample(
    id: 'pay-upi',
    method: 'Bank Transfer / UPI Remark',
    sampleNote: 'Rent Dec 2026 - Apt 4B - Tenant Name',
    whyItHelps:
        'Links the exact bank transaction ID to a specific month and unit.',
  ),
  PaymentRecordExample(
    id: 'pay-cash',
    method: 'Signed Cash Receipt',
    sampleNote:
        'Received ₹18,000 from [Tenant] on 04-12-2026 as full rent for Dec 2026 (Apt 4B). Signed: [Landlord]',
    whyItHelps:
        'Prevents claims of unpaid or partial cash rent months later.',
  ),
];
