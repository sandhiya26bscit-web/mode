/// Verified official government legal reference for rental awareness.
class OfficialLegalReference {
  const OfficialLegalReference({
    required this.id,
    required this.title,
    required this.sourceName,
    required this.jurisdiction,
    required this.url,
    required this.summary,
    required this.verifiedScope,
  });

  final String id;
  final String title;
  final String sourceName;
  final String jurisdiction;
  final String url;
  final String summary;
  final String verifiedScope;
}

/// Note reminding users to verify local state/municipal statutes on official portals.
const String kLegalReferencesNote =
    'Rental rules vary by state, province, or city. Always verify the exact '
    'statute in force for your location using the official government portals below.';

/// Curated official government sources relevant to tenant and rental awareness.
const List<OfficialLegalReference> kOfficialLegalReferences = [
  OfficialLegalReference(
    id: 'gov-mohua-mta',
    title: 'Model Tenancy Act, 2021 (Framework & Guidelines)',
    sourceName:
        'Ministry of Housing and Urban Affairs (MoHUA), Government of India',
    jurisdiction: 'India (Model Framework)',
    url: 'https://mohua.gov.in',
    summary:
        'Model legislation released by MoHUA to guide Indian States and Union Territories on transparent rental agreements and dispute resolution.',
    verifiedScope:
        'Covers written tenancy agreements, a model 2-month residential deposit cap, structural vs. day-to-day maintenance duties, and Rent Authority / Rent Court / Rent Tribunal tiers where adopted by a State/UT.',
  ),
  OfficialLegalReference(
    id: 'gov-indiacode',
    title: 'Central & State Acts Repository (Rent & Tenancy Laws)',
    sourceName:
        'India Code — Legislative Department, Ministry of Law & Justice',
    jurisdiction: 'India (Official Statutes)',
    url: 'https://www.indiacode.nic.in',
    summary:
        'Official Government of India digital repository of enacted Central and State Acts, including state-specific Rent Control and Tenancy Acts.',
    verifiedScope:
        'Provides authentic, up-to-date statutory text for the specific State or Union Territory where your rented property is located.',
  ),
  OfficialLegalReference(
    id: 'gov-hud-tenant',
    title: 'Tenant Rights, Fair Housing & Protections',
    sourceName: 'U.S. Department of Housing and Urban Development (HUD)',
    jurisdiction: 'United States (Federal)',
    url: 'https://www.hud.gov',
    summary:
        'Official federal housing portal covering Fair Housing Act anti-discrimination rules and tenant protections in HUD-assisted housing.',
    verifiedScope:
        'Outlines prohibited housing discrimination, safe and sanitary living standards, timely repairs, reasonable advance written entry notice, and protection from retaliation.',
  ),
  OfficialLegalReference(
    id: 'gov-uk-renting',
    title: 'Private Renting: Rights and Responsibilities',
    sourceName: 'GOV.UK — UK Government',
    jurisdiction: 'United Kingdom',
    url: 'https://www.gov.uk/private-renting',
    summary:
        'Official UK government guidance for private tenants and landlords on tenancy deposits, repairs, safety checks, and notice rules.',
    verifiedScope:
        'Covers tenancy deposit protection schemes, property safety and repair duties, quiet enjoyment, advance notice before routine entry, and lawful possession procedures.',
  ),
];
