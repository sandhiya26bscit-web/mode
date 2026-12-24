import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/topic_card.dart';
import 'landlord_responsibilities_screen.dart';
import 'legal_references_screen.dart';
import 'moving_out_screen.dart';
import 'privacy_awareness_screen.dart';
import 'property_maintenance_screen.dart';
import 'rent_payments_screen.dart';
import 'rental_agreements_screen.dart';
import 'security_deposits_screen.dart';
import 'tenant_rights_screen.dart';
import 'topic_detail_screen.dart';

/// Topics screen organizing all tenant-law guides by legal category.
class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  LegalCategory? _selectedCategory;

  List<LegalTopic> get _topics {
    if (_selectedCategory == null) {
      return kRentoraTopics;
    }
    return kRentoraTopics
        .where((topic) => topic.category == _selectedCategory)
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final topics = _topics;

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.spaceLg,
            AppTokens.spaceLg,
            AppTokens.spaceLg,
            AppTokens.spaceXl,
          ),
          children: [
            Text('Browse Legal Topics', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppTokens.spaceXs),
            Text(
              'Choose a legal category or read every tenant-awareness guide.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.primaryContainer.withValues(alpha: 0.45),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(Icons.description_rounded, color: colors.primary),
                title: const Text('Rental Agreements Guide'),
                subtitle: const Text('Agreements, important clauses & examples'),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const RentalAgreementsScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.secondaryContainer.withValues(alpha: 0.65),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(
                  Icons.account_balance_wallet_rounded,
                  color: colors.primary,
                ),
                title: const Text('Security Deposits Guide'),
                subtitle:
                    const Text('Deposits, refunds, deductions & payment records'),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const SecurityDepositsScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.primaryContainer.withValues(alpha: 0.38),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(Icons.payments_rounded, color: colors.primary),
                title: const Text('Rent Payments Guide'),
                subtitle: const Text(
                  'Due dates, receipts, payment methods & late fees',
                ),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const RentPaymentsScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.secondaryContainer.withValues(alpha: 0.65),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(Icons.shield_rounded, color: colors.primary),
                title: const Text('Tenant Rights Guide'),
                subtitle: const Text(
                  'Rights, responsibilities & simple real examples',
                ),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const TenantRightsScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.primaryContainer.withValues(alpha: 0.38),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(
                  Icons.home_repair_service_rounded,
                  color: colors.primary,
                ),
                title: const Text('Landlord Responsibilities Guide'),
                subtitle: const Text(
                  'Landlord duties, property care & maintenance',
                ),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LandlordResponsibilitiesScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.secondaryContainer.withValues(alpha: 0.65),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(Icons.handyman_rounded, color: colors.primary),
                title: const Text('Property Maintenance Guide'),
                subtitle:
                    const Text('Repairs, plumbing, electrical & checklists'),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const PropertyMaintenanceScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.primaryContainer.withValues(alpha: 0.38),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(Icons.lock_person_rounded, color: colors.primary),
                title: const Text('Privacy Awareness Guide'),
                subtitle: const Text(
                  'Tenant privacy, property entry & communication',
                ),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const PrivacyAwarenessScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.secondaryContainer.withValues(alpha: 0.65),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(Icons.luggage_rounded, color: colors.primary),
                title: const Text('Moving Out Guide'),
                subtitle: const Text(
                  'Notice, inspections, final payments & returning keys',
                ),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const MovingOutScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              color: colors.primaryContainer.withValues(alpha: 0.38),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading:
                    Icon(Icons.account_balance_rounded, color: colors.primary),
                title: const Text('Legal References Guide'),
                subtitle: const Text(
                  'Official government portals, acts & source links',
                ),
                trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LegalReferencesScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: AppTokens.spaceSm),
                    child: FilterChip(
                      label: Text('All (${kRentoraTopics.length})'),
                      selected: _selectedCategory == null,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = null),
                    ),
                  ),
                  for (final category in LegalCategory.values)
                    Padding(
                      padding: const EdgeInsets.only(right: AppTokens.spaceSm),
                      child: FilterChip(
                        avatar: Icon(
                          category.icon,
                          size: 16,
                          color: _selectedCategory == category
                              ? colors.onPrimaryContainer
                              : colors.primary,
                        ),
                        label: Text(category.shortLabel),
                        selected: _selectedCategory == category,
                        onSelected: (selected) => setState(
                          () => _selectedCategory = selected ? category : null,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            for (var i = 0; i < topics.length; i++) ...[
              TopicCard(
                topic: topics[i],
                isBookmarked: widget.appState.isBookmarked(topics[i].id),
                isCompleted: widget.appState.isCompleted(topics[i].id),
                onBookmarkToggle: () =>
                    widget.appState.toggleBookmark(topics[i].id),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TopicDetailScreen(
                        topic: topics[i],
                        appState: widget.appState,
                      ),
                    ),
                  );
                },
              ),
              if (i < topics.length - 1)
                const SizedBox(height: AppTokens.spaceMd),
            ],
          ],
        );
      },
    );
  }
}
