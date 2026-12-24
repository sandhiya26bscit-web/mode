import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/topic_card.dart';
import 'topic_detail_screen.dart';

enum _SavedTab { bookmarks, checklist }

/// Displays bookmarked topics & modules and a persisted move-in/monthly/move-out tenant checklist.
class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  _SavedTab _activeTab = _SavedTab.bookmarks;

  void _showRemovedSnackBar(BuildContext context, String title) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(content: Text('Removed "$title" from bookmarks')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final bookmarks = widget.appState.bookmarkedTopics;
        final bookmarkedModules = widget.appState.bookmarkedModules;
        final totalBookmarks = widget.appState.totalBookmarksCount;
        final checkedCount = widget.appState.checklistCompletedCount;
        final totalChecklist = widget.appState.totalChecklistCount;
        final rentalDone = widget.appState.rentalChecklistCompletedCount;
        final movingOutDone = widget.appState.movingOutChecklistCompletedCount;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTokens.spaceLg,
                AppTokens.spaceLg,
                AppTokens.spaceLg,
                AppTokens.spaceSm,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final textScale =
                      MediaQuery.textScalerOf(context).scale(14) / 14;
                  final isCompact = constraints.maxWidth < 400 || textScale > 1.2;

                  return SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<_SavedTab>(
                      showSelectedIcon: false,
                      style: ButtonStyle(
                        padding: WidgetStatePropertyAll(
                          EdgeInsets.symmetric(
                            horizontal: isCompact ? 8 : 12,
                            vertical: 10,
                          ),
                        ),
                      ),
                      segments: [
                        ButtonSegment(
                          value: _SavedTab.bookmarks,
                          icon: isCompact
                              ? null
                              : const Icon(
                                  Icons.bookmark_outline_rounded,
                                  size: 18,
                                ),
                          label: Text(
                            'Bookmarks ($totalBookmarks)',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        ButtonSegment(
                          value: _SavedTab.checklist,
                          icon: isCompact
                              ? null
                              : const Icon(
                                  Icons.checklist_rounded,
                                  size: 18,
                                ),
                          label: Text(
                            'Checklist ($checkedCount/$totalChecklist)',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                      selected: {_activeTab},
                      onSelectionChanged: (selection) =>
                          setState(() => _activeTab = selection.first),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppTokens.spaceLg,
                  AppTokens.spaceSm,
                  AppTokens.spaceLg,
                  AppTokens.spaceXl,
                ),
                children: [
                  if (_activeTab == _SavedTab.bookmarks) ...[
                    if (totalBookmarks == 0)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppTokens.spaceXl),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: colors.primaryContainer,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.bookmark_add_outlined,
                                  size: 32,
                                  color: colors.primary,
                                ),
                              ),
                              const SizedBox(height: AppTokens.spaceMd),
                              Text(
                                'No bookmarked topics yet',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Tap the bookmark icon on any topic or guide in Home or Topics to save it for quick offline access.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else ...[
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '$totalBookmarks saved ${totalBookmarks == 1 ? 'item' : 'items'}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        TextButton.icon(
                            onPressed: () async {
                              await widget.appState.clearAllBookmarks();
                              if (!context.mounted) {
                                return;
                              }
                              final messenger = ScaffoldMessenger.of(context);
                              messenger.hideCurrentSnackBar();
                              messenger.showSnackBar(
                                const SnackBar(
                                  content: Text('Cleared all bookmarks'),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              size: 18,
                            ),
                            label: const Text('Clear all'),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTokens.spaceSm),
                      for (var i = 0; i < bookmarkedModules.length; i++) ...[
                        Card(
                          color: colors.secondaryContainer.withValues(alpha: 0.65),
                          clipBehavior: Clip.antiAlias,
                          child: ListTile(
                            leading: Icon(
                              bookmarkedModules[i].icon,
                              color: colors.primary,
                            ),
                            title: Text(bookmarkedModules[i].title),
                            subtitle: Text(bookmarkedModules[i].subtitle),
                            trailing: IconButton(
                              icon: Icon(
                                Icons.bookmark_rounded,
                                color: colors.primary,
                              ),
                              tooltip: 'Remove bookmark',
                              onPressed: () async {
                                final title = bookmarkedModules[i].title;
                                await widget.appState.toggleModuleBookmark(
                                  bookmarkedModules[i].id,
                                );
                                if (context.mounted) {
                                  _showRemovedSnackBar(context, title);
                                }
                              },
                            ),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: bookmarkedModules[i].screenBuilder,
                                ),
                              );
                            },
                          ),
                        ),
                        if (i < bookmarkedModules.length - 1 ||
                            bookmarks.isNotEmpty)
                          const SizedBox(height: AppTokens.spaceMd),
                      ],
                      for (var i = 0; i < bookmarks.length; i++) ...[
                        TopicCard(
                          topic: bookmarks[i],
                          isBookmarked: true,
                          isCompleted:
                              widget.appState.isCompleted(bookmarks[i].id),
                          onBookmarkToggle: () async {
                            final title = bookmarks[i].title;
                            await widget.appState
                                .toggleBookmark(bookmarks[i].id);
                            if (context.mounted) {
                              _showRemovedSnackBar(context, title);
                            }
                          },
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => TopicDetailScreen(
                                  topic: bookmarks[i],
                                  appState: widget.appState,
                                ),
                              ),
                            );
                          },
                        ),
                        if (i < bookmarks.length - 1)
                          const SizedBox(height: AppTokens.spaceMd),
                      ],
                    ],
                  ] else ...[
                    Card(
                      color: colors.primaryContainer.withValues(alpha: 0.45),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.checklist_rounded,
                                  size: 18,
                                  color: colors.primary,
                                ),
                                const SizedBox(width: AppTokens.spaceSm),
                                Expanded(
                                  child: Text(
                                    'Checklist Progress: $checkedCount/$totalChecklist',
                                    style: theme.textTheme.titleSmall,
                                  ),
                                ),
                                if (checkedCount > 0)
                                  TextButton(
                                    onPressed: () =>
                                        widget.appState.clearChecklist(),
                                    child: const Text('Reset'),
                                  ),
                              ],
                            ),
                            const SizedBox(height: AppTokens.spaceSm),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppTokens.radiusPill,
                              ),
                              child: LinearProgressIndicator(
                                value: widget.appState.checklistProgressRatio,
                                minHeight: 8,
                              ),
                            ),
                            const SizedBox(height: AppTokens.spaceSm),
                            Text(
                              'Track key rental and moving-out steps. Checkboxes save automatically on your device.',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceLg),
                    Row(
                      children: [
                        Icon(
                          Icons.home_work_outlined,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: AppTokens.spaceSm),
                        Text(
                          'Rental Checklist',
                          style: theme.textTheme.titleMedium,
                        ),
                        const Spacer(),
                        Text(
                          '$rentalDone/${kMoveInChecklist.length}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    for (var i = 0; i < kMoveInChecklist.length; i++) ...[
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: CheckboxListTile(
                          value: widget.appState
                              .isChecklistChecked(kMoveInChecklist[i].id),
                          onChanged: (_) => widget.appState
                              .toggleChecklistItem(kMoveInChecklist[i].id),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.primaryContainer,
                                  borderRadius: BorderRadius.circular(
                                    AppTokens.radiusPill,
                                  ),
                                ),
                                child: Text(
                                  kMoveInChecklist[i].stage,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colors.onPrimaryContainer,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                kMoveInChecklist[i].title,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding:
                                const EdgeInsets.only(top: AppTokens.spaceXs),
                            child: Text(
                              kMoveInChecklist[i].detail,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                      ),
                      if (i < kMoveInChecklist.length - 1)
                        const SizedBox(height: 10),
                    ],
                    const SizedBox(height: AppTokens.spaceLg),
                    Row(
                      children: [
                        Icon(
                          Icons.luggage_rounded,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: AppTokens.spaceSm),
                        Text(
                          'Moving-Out Checklist',
                          style: theme.textTheme.titleMedium,
                        ),
                        const Spacer(),
                        Text(
                          '$movingOutDone/${kMovingOutChecklist.length}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    for (var i = 0; i < kMovingOutChecklist.length; i++) ...[
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: CheckboxListTile(
                          value: widget.appState
                              .isChecklistChecked(kMovingOutChecklist[i].id),
                          onChanged: (_) => widget.appState
                              .toggleChecklistItem(kMovingOutChecklist[i].id),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.secondaryContainer,
                                  borderRadius: BorderRadius.circular(
                                    AppTokens.radiusPill,
                                  ),
                                ),
                                child: Text(
                                  kMovingOutChecklist[i].stage,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colors.onSecondaryContainer,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                kMovingOutChecklist[i].title,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding:
                                const EdgeInsets.only(top: AppTokens.spaceXs),
                            child: Text(
                              kMovingOutChecklist[i].detail,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                      ),
                      if (i < kMovingOutChecklist.length - 1)
                        const SizedBox(height: 10),
                    ],
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
