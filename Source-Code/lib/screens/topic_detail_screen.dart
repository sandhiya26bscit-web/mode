import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

/// Displays plain-English explanations, examples, action steps, and references for one topic.
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.appState,
  });

  final LegalTopic topic;
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final isBookmarked = appState.isBookmarked(topic.id);
        final isCompleted = appState.isCompleted(topic.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(topic.category.shortLabel),
            actions: [
              IconButton(
                icon: Icon(
                  isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_outline_rounded,
                  color: isBookmarked ? colors.primary : null,
                ),
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
                onPressed: () => appState.toggleBookmark(topic.id),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppTokens.spaceLg,
              AppTokens.spaceLg,
              AppTokens.spaceLg,
              AppTokens.spaceXl,
            ),
            children: [
              Container(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                decoration: BoxDecoration(
                  color: colors.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(AppTokens.radiusLg),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: AppTokens.spaceSm,
                      runSpacing: AppTokens.spaceSm,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Chip(
                          avatar: Icon(
                            topic.category.icon,
                            size: 16,
                            color: colors.primary,
                          ),
                          label: Text(topic.category.label),
                          visualDensity: VisualDensity.compact,
                        ),
                        Chip(
                          avatar: Icon(
                            Icons.schedule_rounded,
                            size: 16,
                            color: colors.primary,
                          ),
                          label: Text('${topic.readMinutes} min read'),
                          visualDensity: VisualDensity.compact,
                        ),
                        if (isCompleted)
                          Chip(
                            avatar: Icon(
                              Icons.check_circle_rounded,
                              size: 16,
                              color: colors.primary,
                            ),
                            label: const Text('Completed'),
                            visualDensity: VisualDensity.compact,
                          ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                    Text(topic.title, style: theme.textTheme.headlineSmall),
                    const SizedBox(height: AppTokens.spaceSm),
                    Text(
                      topic.summary,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              _SectionCard(
                title: 'Key Legal Points (Plain English)',
                icon: Icons.menu_book_rounded,
                child: Column(
                  children: [
                    for (var i = 0; i < topic.plainEnglishPoints.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: i == topic.plainEnglishPoints.length - 1
                              ? 0
                              : AppTokens.spaceMd,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: colors.primaryContainer,
                              child: Text(
                                '${i + 1}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colors.onPrimaryContainer,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppTokens.spaceMd),
                            Expanded(
                              child: Text(
                                topic.plainEnglishPoints[i],
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              _SectionCard(
                title: 'Real-Life Example',
                icon: Icons.lightbulb_outline_rounded,
                accentColor: colors.secondaryContainer.withValues(alpha: 0.65),
                child: Text(
                  topic.realLifeExample,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              _SectionCard(
                title: 'Practical Steps for Tenants',
                icon: Icons.checklist_rounded,
                child: Column(
                  children: [
                    for (var i = 0; i < topic.tenantChecklist.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: i == topic.tenantChecklist.length - 1
                              ? 0
                              : 10,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.check_circle_outline_rounded,
                              size: 18,
                              color: colors.primary,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                topic.tenantChecklist[i],
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              _SectionCard(
                title: 'Reference & Legal Scope',
                icon: Icons.balance_rounded,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      topic.legalReference,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    Text(
                      kLegalDisclaimer,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => appState.toggleBookmark(topic.id),
                      icon: Icon(
                        isBookmarked
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_outline_rounded,
                      ),
                      label: Text(isBookmarked ? 'Bookmarked' : 'Bookmark'),
                    ),
                  ),
                  const SizedBox(width: AppTokens.spaceMd),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => appState.toggleCompleted(topic.id),
                      icon: Icon(
                        isCompleted
                            ? Icons.check_circle_rounded
                            : Icons.check_circle_outline_rounded,
                      ),
                      label: Text(
                        isCompleted ? 'Completed' : 'Mark Completed',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
    this.accentColor,
  });

  final String title;
  final IconData icon;
  final Widget child;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: accentColor,
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: colors.primary),
                const SizedBox(width: AppTokens.spaceSm),
                Expanded(
                  child: Text(title, style: theme.textTheme.titleSmall),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceMd),
            child,
          ],
        ),
      ),
    );
  }
}
