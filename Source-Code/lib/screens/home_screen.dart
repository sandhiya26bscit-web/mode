import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../data/topic_search.dart';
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

/// Home screen featuring a welcome banner, search bar, featured topics, and learning cards.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Set<String> _featuredIds = {
    'lease-essentials',
    'deposit-rules',
    'habitability-repairs',
    'eviction-protections',
  };

  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  LegalCategory? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LegalTopic> get _featuredTopics => kRentoraTopics
      .where((topic) => _featuredIds.contains(topic.id))
      .toList(growable: false);

  TopicSearchResults get _searchResults => searchAllLegalAwareness(
        _query,
        selectedCategory: _selectedCategory,
      );

  void _openTopic(LegalTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          appState: widget.appState,
        ),
      ),
    );
  }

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
        final featured = _featuredTopics;
        final completed = widget.appState.completedCount;
        final total = widget.appState.totalTopics;
        final showFeatured = _query.trim().isEmpty && _selectedCategory == null;

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.spaceLg,
            AppTokens.spaceLg,
            AppTokens.spaceLg,
            AppTokens.spaceXl,
          ),
          children: [
            _WelcomeBanner(
              completed: completed,
              total: total,
              progressRatio: widget.appState.progressRatio,
            ),
            const SizedBox(height: AppTokens.spaceLg),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search rights, deposits, notice, repairs...',
                prefixIcon: Icon(Icons.search_rounded, color: colors.primary),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded),
                        tooltip: 'Clear search',
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
            if (showFeatured) ...[
              const SizedBox(height: AppTokens.spaceLg),
              Card(
                color: colors.primaryContainer.withValues(alpha: 0.5),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const RentalAgreementsScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.description_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Rental Agreements Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Learn key clauses & real examples before signing',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Card(
                color: colors.secondaryContainer.withValues(alpha: 0.65),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SecurityDepositsScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.account_balance_wallet_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Security Deposits Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Deposits, refunds, deductions & payment records',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Card(
                color: colors.primaryContainer.withValues(alpha: 0.38),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const RentPaymentsScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.payments_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Rent Payments Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Due dates, receipts, payment methods & late fees',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Card(
                color: colors.secondaryContainer.withValues(alpha: 0.65),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const TenantRightsScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.shield_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tenant Rights Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Rights, responsibilities & simple real examples',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Card(
                color: colors.primaryContainer.withValues(alpha: 0.38),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const LandlordResponsibilitiesScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.home_repair_service_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Landlord Responsibilities Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Landlord duties, property care & maintenance',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Card(
                color: colors.secondaryContainer.withValues(alpha: 0.65),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const PropertyMaintenanceScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.handyman_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Property Maintenance Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Repairs, plumbing, electrical & checklists',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Card(
                color: colors.primaryContainer.withValues(alpha: 0.38),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const PrivacyAwarenessScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.lock_person_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Privacy Awareness Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Tenant privacy, property entry & communication',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Card(
                color: colors.secondaryContainer.withValues(alpha: 0.65),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const MovingOutScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.luggage_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Moving Out Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Notice, inspections, final payments & returning keys',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Card(
                color: colors.primaryContainer.withValues(alpha: 0.38),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const LegalReferencesScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusSm),
                          ),
                          child: Icon(
                            Icons.account_balance_rounded,
                            color: colors.onPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Legal References Guide',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Official government portals, acts & source links',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: colors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              Row(
                children: [
                  Icon(Icons.auto_awesome_rounded,
                      size: 18, color: colors.primary),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(
                    child: Text(
                      'Featured Topics',
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceMd),
              SizedBox(
                height: 176 +
                    ((MediaQuery.textScalerOf(context).scale(14) / 14 - 1.0)
                            .clamp(0.0, 1.0) *
                        72),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: featured.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppTokens.spaceMd),
                  itemBuilder: (context, index) {
                    final topic = featured[index];
                    return _FeaturedTopicCard(
                      topic: topic,
                      isCompleted: widget.appState.isCompleted(topic.id),
                      onTap: () => _openTopic(topic),
                    );
                  },
                ),
              ),
            ],
            const SizedBox(height: AppTokens.spaceLg),
            Row(
              children: [
                Icon(Icons.menu_book_rounded, size: 18, color: colors.primary),
                const SizedBox(width: AppTokens.spaceSm),
                Expanded(
                  child: Text(
                    'Learning Guides',
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '${searchResults.totalCount} ${searchResults.totalCount == 1 ? 'result' : 'results'}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceMd),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: AppTokens.spaceSm),
                    child: FilterChip(
                      label: const Text('All'),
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
            const SizedBox(height: AppTokens.spaceMd),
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
                        'No matching legal topics',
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
                  onTap: () => _openTopic(topics[i]),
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

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({
    required this.completed,
    required this.total,
    required this.progressRatio,
  });

  final int completed;
  final int total;
  final double progressRatio;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.brandBlueDark, AppTheme.brandBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
      ),
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                ),
                child: const Icon(
                  Icons.shield_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppTokens.spaceMd),
              Expanded(
                child: Text(
                  'Welcome to Rentora',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(AppTokens.radiusPill),
                ),
                child: Text(
                  '$completed / $total',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            'Know your tenant rights in plain English—explore lease rules, security deposits, and legal protections.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTokens.radiusPill),
            child: LinearProgressIndicator(
              value: progressRatio,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.24),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            '${(progressRatio * 100).round()}% overall learning progress',
            style: theme.textTheme.labelSmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedTopicCard extends StatelessWidget {
  const _FeaturedTopicCard({
    required this.topic,
    required this.isCompleted,
    required this.onTap,
  });

  final LegalTopic topic;
  final bool isCompleted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SizedBox(
      width: 244,
      child: Card(
        color: colors.secondaryContainer.withValues(alpha: 0.7),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                      ),
                      child: Icon(
                        topic.category.icon,
                        size: 16,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceSm),
                    Text(
                      'Featured',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    if (isCompleted)
                      Icon(
                        Icons.check_circle_rounded,
                        size: 16,
                        color: colors.primary,
                      )
                    else
                      Text(
                        '${topic.readMinutes} min',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  topic.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall,
                ),
                const Spacer(),
                Row(
                  children: [
                    Text(
                      topic.category.shortLabel,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: colors.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
