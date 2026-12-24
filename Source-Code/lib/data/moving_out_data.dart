import 'package:material_ui/material_ui.dart';

/// Structured educational step covering one stage of moving out.
class MovingOutStep {
  const MovingOutStep({
    required this.id,
    required this.stepNumber,
    required this.title,
    required this.icon,
    required this.summary,
    required this.checklistPoints,
    required this.practicalTip,
  });

  final String id;
  final int stepNumber;
  final String title;
  final IconData icon;
  final String summary;
  final List<String> checklistPoints;
  final String practicalTip;
}

/// Overview of smooth, documented move-out procedures.
const String kMovingOutOverviewText =
    'A well-documented move-out protects your security deposit and prevents '
    'surprise charges after you leave. Follow these four stages—notice '
    'communication, final inspection, final payments, and key handover—for a clean exit.';

/// Four core move-out stages: notice, inspections, final payments, and returning keys.
const List<MovingOutStep> kMovingOutSteps = [
  MovingOutStep(
    id: 'mo-notice',
    stepNumber: 1,
    title: 'Notice Communication',
    icon: Icons.mark_email_read_rounded,
    summary:
        'Deliver clear written notice within the contract’s notice window (commonly 30 or 60 days).',
    checklistPoints: [
      'Check your lease for the exact notice period and whether notice must align with the 1st of a month.',
      'Send notice via an agreed written channel (email, messaging app, or signed letter) and keep proof.',
      'Include your planned move-out date, unit address, and forwarding address or bank details for your deposit.',
    ],
    practicalTip:
        'Practical Tip: Set a calendar reminder 45–60 days before your lease end date so you never miss the notice window.',
  ),
  MovingOutStep(
    id: 'mo-inspection',
    stepNumber: 2,
    title: 'Move-Out Inspection',
    icon: Icons.fact_check_rounded,
    summary:
        'Document the empty, cleaned unit and complete a joint walkthrough before handing over keys.',
    checklistPoints: [
      'Clean floors, kitchen surfaces, bathrooms, and remove all personal belongings and trash.',
      'Take timestamped photos and a slow walkthrough video of every room, wall, and appliance.',
      'Ask the landlord to attend a joint walkthrough and note any pre-existing wear vs. new damage in writing.',
    ],
    practicalTip:
        'Practical Tip: Compare move-out photos side-by-side with your move-in photos to resolve wear-and-tear questions immediately.',
  ),
  MovingOutStep(
    id: 'mo-final-payments',
    stepNumber: 3,
    title: 'Final Payments & Utilities',
    icon: Icons.receipt_long_rounded,
    summary:
        'Settle final rent, prorated days, and metered utility bills cleanly with written receipts.',
    checklistPoints: [
      'Record final electricity, water, and gas meter readings with a timestamped photo on handover day.',
      'Pay any remaining rent or agreed prorated days via traceable bank transfer or UPI.',
      'Confirm in writing how the security deposit refund will be transferred and within how many days.',
    ],
    practicalTip:
        'Practical Tip: Close or transfer internet and gas connections in your name so you are not billed after moving out.',
  ),
  MovingOutStep(
    id: 'mo-return-keys',
    stepNumber: 4,
    title: 'Returning Keys & Handover Proof',
    icon: Icons.vpn_key_rounded,
    summary:
        'Hand over all keys, access cards, and parking remotes together with a signed handover receipt.',
    checklistPoints: [
      'Return every duplicate key, mailbox key, gate remote, and society access card.',
      'Collect a short signed or messaged key-return acknowledgment stating the exact handover date.',
      'Keep your handover confirmation and final walkthrough video until your full deposit refund clears.',
    ],
    practicalTip:
        'Practical Tip: Never leave keys with an unauthorized neighbor or inside an unlocked mailbox without written confirmation.',
  ),
];
