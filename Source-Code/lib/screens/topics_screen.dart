import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../data/topic_search.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/learning_progress_card.dart';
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
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  LegalCategory? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  TopicSearchResults get _searchResults => searchAllLegalAwareness(
        _query,
        selectedCategory: _selectedCategory,
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final searchResults = _searchResults;
        final topics = searchResults.topics;
        final matchedModules = searchResults.modules;
        final showModuleCards = _query.trim().isEmpty && _selectedCategory == null;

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
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search all topics, clauses, deposits, repairs...',
                prefixIcon: Icon(Icons.search_rounded, color: colors.primary),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded),
                        tooltip: 'Clear topic search',
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            if (showModuleCards) ...[
              LearningProgressCard(
                appState: widget.appState,
                showCategoryBreakdown: false,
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
            ],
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
            if (searchResults.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.spaceXl),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 40,
                        color: colors.primary,
                      ),
                      const SizedBox(height: AppTokens.spaceSm),
                      Text(
                        'No matching topics found',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppTokens.spaceXs),
                      TextButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _query = '';
                            _selectedCategory = null;
                          });
                        },
                        child: const Text('Clear filters'),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              for (var i = 0; i < matchedModules.length; i++) ...[
                Card(
                  color: colors.secondaryContainer.withValues(alpha: 0.65),
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: Icon(matchedModules[i].icon, color: colors.primary),
                    title: Text(matchedModules[i].title),
                    subtitle: Text(matchedModules[i].subtitle),
                    trailing: IconButton(
                      icon: Icon(
                        widget.appState
                                .isModuleBookmarked(matchedModules[i].id)
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_outline_rounded,
                        color: widget.appState
                                .isModuleBookmarked(matchedModules[i].id)
                            ? colors.primary
                            : colors.onSurfaceVariant,
                      ),
                      tooltip: widget.appState
                              .isModuleBookmarked(matchedModules[i].id)
                          ? 'Remove bookmark'
                          : 'Bookmark guide',
                      onPressed: () => widget.appState
                          .toggleModuleBookmark(matchedModules[i].id),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: matchedModules[i].screenBuilder,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),
              ],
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
          ],
        );
      },
    );
  }
}
