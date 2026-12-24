import 'package:material_ui/material_ui.dart';

/// Structured educational item covering one landlord duty, property-care, or maintenance rule.
class LandlordDutyItem {
  const LandlordDutyItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.details,
    required this.example,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final List<String> details;
  final String example;
}

/// Overview of landlord duties, property care, and maintenance obligations.
const String kLandlordOverviewText =
    'A landlord must provide and maintain a safe, livable rental home throughout '
    'the tenancy. Understanding landlord duties—from structural upkeep and '
    'essential repairs to fair notice and documentation—helps tenants know what '
    'to expect and request repairs properly.';

/// Core landlord legal duties and property-care standards.
const List<LandlordDutyItem> kLandlordDutiesList = [
  LandlordDutyItem(
    id: 'll-habitable',
    title: 'Provide a Safe & Habitable Home',
    icon: Icons.home_work_rounded,
    summary:
        'Deliver the property in clean, safe, and move-in-ready condition with working utilities.',
    details: [
      'Ensure weatherproof roofs, walls, windows, and functioning exterior door locks.',
      'Provide reliable access to running water, sanitation, and safe electrical wiring.',
      'Meet local building, fire, and health safety standards before handing over keys.',
    ],
    example:
        'Example: Before a new tenant moves in, the landlord tests all switches, checks for active water supply, and ensures the main door deadbolt locks securely.',
  ),
  LandlordDutyItem(
    id: 'll-privacy-notice',
    title: 'Respect Privacy & Give Entry Notice',
    icon: Icons.door_front_door_rounded,
    summary:
        'Respect the tenant’s quiet enjoyment and give advance notice before routine visits.',
    details: [
      'Provide 24–48 hours written notice for inspections, routine repairs, or property showings.',
      'Schedule visits during reasonable daytime hours unless the tenant agrees otherwise.',
      'Enter without prior notice only during genuine emergencies such as fire or burst pipes.',
    ],
    example:
        'Example: A landlord sends a message a day ahead to arrange a 2:00 PM plumber visit rather than letting themselves in unannounced.',
  ),
  LandlordDutyItem(
    id: 'll-docs-deposit',
    title: 'Issue Receipts & Account for Deposits',
    icon: Icons.receipt_long_rounded,
    summary:
        'Provide signed lease copies, rent receipts, and fair, itemized deposit accounting.',
    details: [
      'Give the tenant a fully signed copy of the written rental agreement and any addenda.',
      'Provide receipts for security deposits and cash rent payments upon request.',
      'Return the refundable deposit within the agreed timeline with itemized proof for any lawful deductions.',
    ],
    example:
        'Example: At move-out, the landlord provides a written breakdown with repair invoices for a broken cabinet door while refunding the rest of the deposit.',
  ),
];

/// Landlord property care and ongoing maintenance obligations.
const List<LandlordDutyItem> kLandlordMaintenanceList = [
  LandlordDutyItem(
    id: 'll-structural',
    title: 'Structural & Essential System Repairs',
    icon: Icons.plumbing_rounded,
    summary:
        'Handle major repairs to plumbing, electrical lines, roofing, and heating/cooling systems.',
    details: [
      'Fix roof leaks, damp walls, sewage backups, and main water-line issues promptly.',
      'Repair landlord-supplied appliances (such as geysers or ACs) when they fail from age or normal use.',
      'Avoid shifting structural repair costs onto the tenant unless caused by tenant misuse.',
    ],
    example:
        'Example: When an aging water heater stops heating due to worn-out coils, the landlord arranges and pays for the technician or replacement.',
  ),
  LandlordDutyItem(
    id: 'll-common-areas',
    title: 'Common Areas & Property Care',
    icon: Icons.apartment_rounded,
    summary:
        'Keep shared hallways, stairs, lighting, gates, and building exteriors safe and maintained.',
    details: [
      'Maintain stair railings, corridor lights, elevators, and shared entry security.',
      'Address pest infestations or garbage/drainage hazards affecting the building structure.',
      'Ensure routine preventive maintenance does not disrupt essential services without notice.',
    ],
    example:
        'Example: When exterior staircase lights burn out, the landlord replaces them promptly so residents can walk safely at night.',
  ),
  LandlordDutyItem(
    id: 'll-timely-response',
    title: 'Timely Repair Response & Communication',
    icon: Icons.build_circle_rounded,
    summary:
        'Acknowledge written repair requests promptly and schedule qualified technicians.',
    details: [
      'Respond urgently to safety or habitability issues (no water, power hazards, broken locks).',
      'Communicate clear repair dates and keep the tenant updated if parts are delayed.',
      'Never retaliate with rent hikes or eviction threats when a tenant requests needed repairs.',
    ],
    example:
        'Example: After receiving photos of a leaking bathroom pipe, the landlord confirms a plumber appointment for the next morning.',
  ),
];
