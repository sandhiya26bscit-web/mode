import 'package:material_ui/material_ui.dart';

/// Structured educational block covering one area of property maintenance.
class MaintenanceTopicBlock {
  const MaintenanceTopicBlock({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.actionSteps,
    required this.urgencyNote,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final List<String> actionSteps;
  final String urgencyNote;
}

/// Actionable maintenance checklist item for tenants.
class MaintenanceChecklistItem {
  const MaintenanceChecklistItem({
    required this.id,
    required this.area,
    required this.title,
    required this.detail,
  });

  final String id;
  final String area;
  final String title;
  final String detail;
}

/// Overview of property maintenance guidance for tenants.
const String kMaintenanceOverviewText =
    'Knowing how to report repairs, handle urgent plumbing or electrical issues '
    'safely, and follow routine maintenance checklists protects your safety and '
    'prevents unfair damage disputes.';

/// Core sections covering repairs, plumbing, and electrical issues.
const List<MaintenanceTopicBlock> kMaintenanceSections = [
  MaintenanceTopicBlock(
    id: 'maint-repairs',
    title: 'Repairs & Written Requests',
    icon: Icons.build_rounded,
    summary:
        'Report defects promptly in writing with clear photos so there is a documented repair timeline.',
    actionSteps: [
      'Take clear, well-lit photos or a short video showing the problem and surrounding area.',
      'Send a dated message or email describing the issue, location, and whether it affects safety.',
      'Keep copies of all replies and technician visit dates; avoid unauthorized structural fixes.',
    ],
    urgencyNote:
        'Urgency Tip: Flag broken exterior locks, active leaks, or heating failures as urgent safety repairs.',
  ),
  MaintenanceTopicBlock(
    id: 'maint-plumbing',
    title: 'Plumbing & Water Leaks',
    icon: Icons.plumbing_rounded,
    summary:
        'Act quickly on dripping pipes, clogged drains, or damp spots to prevent water damage and mold.',
    actionSteps: [
      'Locate your unit’s main water shut-off valve on move-in day so you can stop active flooding fast.',
      'Place a bucket or towels under sudden sink/pipe leaks and notify the landlord immediately.',
      'Avoid pouring grease, wipes, or harsh chemical drain openers down sinks and toilets.',
    ],
    urgencyNote:
        'Urgency Tip: Burst pipes, sewage backups, or zero running water require immediate emergency notice.',
  ),
  MaintenanceTopicBlock(
    id: 'maint-electrical',
    title: 'Electrical Issues & Safety',
    icon: Icons.electrical_services_rounded,
    summary:
        'Treat flickering lights, warm outlets, and tripping breakers as potential fire hazards.',
    actionSteps: [
      'Know where the main circuit breaker (MCB/distribution board) is located and label key switches.',
      'Unplug appliances if an outlet sparks, smells burnt, or feels hot—never tape over a tripping breaker.',
      'Request a licensed electrician from your landlord for loose sockets, exposed wires, or frequent trips.',
    ],
    urgencyNote:
        'Urgency Tip: Turn off the affected circuit immediately if you smell burning plastic or see sparks.',
  ),
];

/// Interactive maintenance checklist covering routine and safety checks.
const List<MaintenanceChecklistItem> kMaintenanceChecklistItems = [
  MaintenanceChecklistItem(
    id: 'pm-water-valve',
    area: 'Plumbing',
    title: 'Locate main water shut-off valve',
    detail: 'Know how to turn off water in under 30 seconds during a leak.',
  ),
  MaintenanceChecklistItem(
    id: 'pm-breaker-box',
    area: 'Electrical',
    title: 'Check & label circuit breaker panel',
    detail: 'Verify switches for kitchen, bathroom, and AC circuits.',
  ),
  MaintenanceChecklistItem(
    id: 'pm-under-sink',
    area: 'Plumbing',
    title: 'Inspect under-sink pipes & traps monthly',
    detail: 'Check for slow drips, dampness, or loose drain fittings.',
  ),
  MaintenanceChecklistItem(
    id: 'pm-outlets',
    area: 'Electrical',
    title: 'Test sockets & avoid overloaded power strips',
    detail: 'Ensure outlets sit flush and never daisy-chain heavy appliances.',
  ),
  MaintenanceChecklistItem(
    id: 'pm-repair-log',
    area: 'Repairs',
    title: 'Log every repair request with date & photos',
    detail: 'Keep written proof so unresolved defects are not blamed on you.',
  ),
];
