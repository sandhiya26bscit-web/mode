import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/learning_progress_card.dart';
import 'legal_references_screen.dart';
import 'reference_screen.dart';

/// Profile screen displaying learner progress, appearance settings, legal reference, and reset.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.appState});

  final AppState appState;

  void _openReference(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Legal Reference')),
          body: const ReferenceScreen(),
        ),
      ),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset Learning Progress?'),
        content: const Text(
          'This will clear your completed topics, bookmarks, checklist ticks, and quiz scores.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await appState.resetProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final brightness = theme.brightness;
    final isDark = brightness == Brightness.dark;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.spaceLg,
            AppTokens.spaceLg,
            AppTokens.spaceLg,
            AppTokens.spaceXl,
          ),
          children: [
            Card(
              color: colors.primaryContainer.withValues(alpha: 0.45),
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: colors.primary,
                      child: Icon(
                        Icons.person_rounded,
                        size: 30,
                        color: colors.onPrimary,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceLg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tenant Learner',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Offline Legal Awareness Profile',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            LearningProgressCard(appState: appState),
            const SizedBox(height: AppTokens.spaceMd),
            Row(
              children: [
                Expanded(
                  child: _ProfileStat(
                    icon: Icons.menu_book_rounded,
                    value: '${appState.completedCount}/${appState.totalTopics}',
                    label: 'Lessons Read',
                  ),
                ),
                const SizedBox(width: AppTokens.spaceMd),
                Expanded(
                  child: _ProfileStat(
                    icon: Icons.emoji_events_rounded,
                    value:
                        '${appState.bestQuizScore}/${kRentoraQuizQuestions.length}',
                    label: 'Best Quiz',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Row(
              children: [
                Expanded(
                  child: _ProfileStat(
                    icon: Icons.bookmark_rounded,
                    value: '${appState.totalBookmarksCount}',
                    label: 'Bookmarks',
                  ),
                ),
                const SizedBox(width: AppTokens.spaceMd),
                Expanded(
                  child: _ProfileStat(
                    icon: Icons.checklist_rounded,
                    value:
                        '${appState.checklistCompletedCount}/${appState.totalChecklistCount}',
                    label: 'Checklist',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceLg),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: Icon(
                      isDark
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      color: colors.primary,
                    ),
                    title: const Text('Dark Theme'),
                    subtitle: const Text('Switch between light and dark mode'),
                    value: isDark,
                    onChanged: (_) => appState.toggleTheme(brightness),
                  ),
                  Divider(height: 1, color: colors.outlineVariant),
                  ListTile(
                    leading: Icon(Icons.balance_rounded, color: colors.primary),
                    title: const Text('Legal Reference & Red Flags'),
                    subtitle: const Text('Quick glossary of tenancy terms'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _openReference(context),
                  ),
                  Divider(height: 1, color: colors.outlineVariant),
                  ListTile(
                    leading: Icon(
                      Icons.account_balance_rounded,
                      color: colors.primary,
                    ),
                    title: const Text('Official Government References'),
                    subtitle: const Text('Verified sources & official links'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const LegalReferencesScreen(),
                        ),
                      );
                    },
                  ),
                  Divider(height: 1, color: colors.outlineVariant),
                  ListTile(
                    leading: Icon(Icons.restart_alt_rounded, color: colors.error),
                    title: const Text('Reset Learning Progress'),
                    subtitle:
                        const Text('Clear bookmarks, checklist, and scores'),
                    onTap: () => _confirmReset(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: AppTokens.spaceSm),
                        Text('Legal Scope', style: theme.textTheme.titleSmall),
                      ],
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
            ),
          ],
        );
      },
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Icon(icon, size: 18, color: colors.primary),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: theme.textTheme.titleMedium),
                  Text(
                    label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
