import 'package:material_ui/material_ui.dart';

import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

/// Displays completed lessons, overall learning percentage, and per-category progress.
class LearningProgressCard extends StatelessWidget {
  const LearningProgressCard({
    super.key,
    required this.appState,
    this.showCategoryBreakdown = true,
  });

  final AppState appState;
  final bool showCategoryBreakdown;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completed = appState.completedCount;
    final total = appState.totalTopics;
    final percent = appState.progressPercentage;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  ),
                  child: Icon(
                    Icons.trending_up_rounded,
                    color: colors.onPrimaryContainer,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppTokens.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Learning Progress',
                        style: theme.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$completed of $total lessons completed',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(AppTokens.radiusPill),
                  ),
                  child: Text(
                    '$percent%',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceMd),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTokens.radiusPill),
              child: LinearProgressIndicator(
                value: appState.progressRatio,
                minHeight: 10,
                backgroundColor: colors.primaryContainer.withValues(alpha: 0.55),
              ),
            ),
            if (showCategoryBreakdown) ...[
              const SizedBox(height: AppTokens.spaceMd),
              Wrap(
                spacing: AppTokens.spaceSm,
                runSpacing: AppTokens.spaceSm,
                children: [
                  for (final category in LegalCategory.values)
                    _CategoryProgressChip(
                      label: category.shortLabel,
                      completed: appState.completedCountForCategory(category),
                      total: appState.totalCountForCategory(category),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CategoryProgressChip extends StatelessWidget {
  const _CategoryProgressChip({
    required this.label,
    required this.completed,
    required this.total,
  });

  final String label;
  final int completed;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final done = total > 0 && completed == total;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: done
            ? colors.primaryContainer
            : colors.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppTokens.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (done) ...[
            Icon(
              Icons.check_circle_rounded,
              size: 13,
              color: colors.onPrimaryContainer,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            '$label $completed/$total',
            style: theme.textTheme.labelSmall?.copyWith(
              color: done
                  ? colors.onPrimaryContainer
                  : colors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
