import 'package:material_ui/material_ui.dart';

/// Structured educational block covering tenant privacy, entry rules, or landlord communication.
class PrivacyTopicBlock {
  const PrivacyTopicBlock({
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

/// Sample written message template for polite, documented landlord communication.
class CommunicationTemplate {
  const CommunicationTemplate({
    required this.id,
    required this.situation,
    required this.sampleMessage,
    required this.whyItWorks,
  });

  final String id;
  final String situation;
  final String sampleMessage;
  final String whyItWorks;
}

/// Overview of tenant privacy and quiet enjoyment.
const String kPrivacyOverviewText =
    'Even when you rent, your home is your private living space. Understanding '
    'quiet enjoyment, lawful property entry rules, and respectful written '
    'communication helps protect your privacy while keeping a cooperative '
    'relationship with your landlord.';

/// Core sections covering tenant privacy, property entry, and communication with landlords.
const List<PrivacyTopicBlock> kPrivacySections = [
  PrivacyTopicBlock(
    id: 'priv-quiet-enjoyment',
    title: 'Tenant Privacy & Quiet Enjoyment',
    icon: Icons.shield_moon_rounded,
    summary:
        'You have the legal right to live peacefully without unannounced visits, surveillance, or harassment.',
    keyPoints: [
      'Quiet enjoyment means your landlord cannot drop in casually or disturb your daily use of the unit.',
      'Cameras or recording devices may not be placed inside private living areas without clear consent.',
      'Do not change exterior locks without permission unless permitted by local law; keep communication transparent.',
    ],
    practicalTip:
        'Practical Tip: Check your lease for any entry-notice or privacy clauses before moving in.',
  ),
  PrivacyTopicBlock(
    id: 'priv-property-entry',
    title: 'Property Entry & Advance Notice',
    icon: Icons.lock_clock_rounded,
    summary:
        'Routine inspections, repairs, and showings require reasonable advance notice during daytime hours.',
    keyPoints: [
      'Standard practice requires 24–48 hours advance written notice stating the date, time window, and purpose.',
      'Immediate entry without advance notice is reserved for genuine emergencies (fire, gas leak, burst pipe).',
      'If a proposed time conflicts with work or class, politely propose an alternate slot in writing.',
    ],
    practicalTip:
        'Practical Tip: Keep a dated log of any unannounced entries, including messages or photos.',
  ),
  PrivacyTopicBlock(
    id: 'priv-communication',
    title: 'Communication with Landlords',
    icon: Icons.forum_rounded,
    summary:
        'Clear, polite written messages prevent misunderstandings and create a reliable record.',
    keyPoints: [
      'Use email or text/chat for scheduling visits, confirming repairs, and summarizing phone calls.',
      'Keep messages factual, respectful, and specific about dates, times, and access instructions.',
      'Confirm in writing when a technician has permission to enter or when you prefer to be present.',
    ],
    practicalTip:
        'Practical Tip: Follow up any verbal hallway conversation with a short 2-line confirmation message.',
  ),
];

/// Practical message templates for common entry and privacy situations.
const List<CommunicationTemplate> kCommunicationTemplates = [
  CommunicationTemplate(
    id: 'comm-notice',
    situation: 'Requesting Advance Entry Notice',
    sampleMessage:
        'Hi [Landlord], I want to make sure the home is ready for visits. Could you please send at least 24 hours notice before routine inspections or showings?',
    whyItWorks:
        'Sets a clear, polite boundary in writing without escalating conflict.',
  ),
  CommunicationTemplate(
    id: 'comm-reschedule',
    situation: 'Rescheduling a Repair Visit',
    sampleMessage:
        'Thanks for arranging the plumber. I am unavailable Tuesday at 10 AM—would Wednesday between 2 PM and 5 PM work so I can be home?',
    whyItWorks:
        'Offers a concrete alternative window while documenting cooperation.',
  ),
];
