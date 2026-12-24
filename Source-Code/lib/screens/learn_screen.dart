import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/topic_card.dart';
import 'topic_detail_screen.dart';

/// Topic discovery screen with learning progress, search, and category filters.
class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  LegalCategory? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LegalTopic> get _filteredTopics {
    final normalized = _query.trim().toLowerCase();
    return kRentoraTopics.where((topic) {
      if (_selectedCategory != null && topic.category != _selectedCategory) {
        return false;
      }
      if (normalized.isEmpty) {
        return true;
      }
      final searchable = [
        topic.title,
        topic.summary,
        topic.category.label,
        topic.realLifeExample,
        ...topic.plainEnglishPoints,
      ].join(' ').toLowerCase();
      return searchable.contains(normalized);
    }).toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final topics = _filteredTopics;
        final completed = widget.appState.completedCount;
        final total = widget.appState.totalTopics;

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.spaceLg,
            AppTokens.spaceLg,
            AppTokens.spaceLg,
            AppTokens.spaceXl,
          ),
          children: [
            Container(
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
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusSm),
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
                          'Tenant Legal Awareness',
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
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusPill),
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
                    'Plain-English tenant rights, lease clauses, deposit rules, and real examples.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppTokens.radiusPill),
                    child: LinearProgressIndicator(
                      value: widget.appState.progressRatio,
                      minHeight: 8,
                      backgroundColor: Colors.white.withValues(alpha: 0.24),
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              ),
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
            const SizedBox(height: AppTokens.spaceLg),
            if (topics.isEmpty)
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
            else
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
