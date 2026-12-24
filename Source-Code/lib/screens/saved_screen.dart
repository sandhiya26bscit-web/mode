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

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTokens.spaceLg,
                AppTokens.spaceLg,
                AppTokens.spaceLg,
                AppTokens.spaceSm,
              ),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<_SavedTab>(
                  segments: [
                    ButtonSegment(
                      value: _SavedTab.bookmarks,
                      icon: const Icon(Icons.bookmark_outline_rounded),
                      label: Text('Bookmarks ($totalBookmarks)'),
                    ),
                    ButtonSegment(
                      value: _SavedTab.checklist,
                      icon: const Icon(Icons.checklist_rounded),
                      label: Text(
                        'Checklist ($checkedCount/${kMoveInChecklist.length})',
                      ),
                    ),
                  ],
                  selected: {_activeTab},
                  onSelectionChanged: (selection) =>
                      setState(() => _activeTab = selection.first),
                ),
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
                          Text(
                            '$totalBookmarks saved ${totalBookmarks == 1 ? 'item' : 'items'}',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const Spacer(),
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
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              size: 18,
                              color: colors.primary,
                            ),
                            const SizedBox(width: AppTokens.spaceSm),
                            Expanded(
                              child: Text(
                                'Track key tenancy steps from move-in to deposit refund. Progress is stored offline on your device.',
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                    for (var i = 0; i < kMoveInChecklist.length; i++) ...[
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: CheckboxListTile(
                          value: widget.appState
                              .isChecklistChecked(kMoveInChecklist[i].id),
                          onChanged: (_) => widget.appState
                              .toggleChecklistItem(kMoveInChecklist[i].id),
                          title: Row(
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
                              const SizedBox(width: AppTokens.spaceSm),
                              Expanded(
                                child: Text(
                                  kMoveInChecklist[i].title,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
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
