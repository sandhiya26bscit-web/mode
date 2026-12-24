import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../services/notification_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/learning_progress_card.dart';
import 'legal_references_screen.dart';
import 'reference_screen.dart';
import 'topic_detail_screen.dart';

/// User profile screen displaying user details, quiz scores, bookmarks, and learning progress.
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

  Future<void> _showEditProfileDialog(BuildContext context) async {
    final result = await showDialog<({String name, String email})>(
      context: context,
      builder: (_) => _EditProfileDialog(
        initialName: appState.userName,
        initialEmail: appState.userEmail,
      ),
    );

    if (result != null) {
      await appState.updateUserProfile(
        name: result.name,
        email: result.email,
      );
    }
  }

  Future<void> _pickReminderTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: appState.reminderHour,
        minute: appState.reminderMinute,
      ),
    );
    if (picked != null) {
      await appState.setReminderTime(hour: picked.hour, minute: picked.minute);
    }
  }

  Future<void> _toggleNotifications(BuildContext context, bool enabled) async {
    final ok = await appState.setNotificationsEnabled(enabled);
    if (!context.mounted) {
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    if (enabled && !ok) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            'Notification permission denied. Enable it in Android Settings.',
          ),
        ),
      );
    } else if (enabled) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            'Learning reminders enabled (${appState.reminderFrequency.label}).',
          ),
        ),
      );
    }
  }

  Future<void> _sendTestReminder(BuildContext context) async {
    final sent = await appState.sendTestReminder();
    if (!context.mounted) {
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          sent
              ? 'Test learning reminder sent.'
              : 'Allow notification permission first to receive reminders.',
        ),
      ),
    );
  }

  String _formatReminderTime(BuildContext context) {
    final time = TimeOfDay(
      hour: appState.reminderHour,
      minute: appState.reminderMinute,
    );
    return time.format(context);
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
        final savedTopics = appState.bookmarkedTopics;
        final savedModules = appState.bookmarkedModules;
        final totalBookmarks = appState.totalBookmarksCount;
        final lastScoreLabel = appState.lastQuizScore == null
            ? '—'
            : '${appState.lastQuizScore}/${kRentoraQuizQuestions.length}';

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
                            appState.userName,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            appState.userEmail,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: 'Edit profile',
                      onPressed: () => _showEditProfileDialog(context),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            LearningProgressCard(appState: appState),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.emoji_events_rounded,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: AppTokens.spaceSm),
                        Text(
                          'Quiz Scores',
                          style: theme.textTheme.titleSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricBox(
                            value:
                                '${appState.bestQuizScore}/${kRentoraQuizQuestions.length}',
                            label: 'Best Score',
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceSm),
                        Expanded(
                          child: _MetricBox(
                            value: lastScoreLabel,
                            label: 'Last Score',
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceSm),
                        Expanded(
                          child: _MetricBox(
                            value: '${appState.quizAttempts}',
                            label: 'Attempts',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.bookmark_rounded,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: AppTokens.spaceSm),
                        Text(
                          'Saved Bookmarks',
                          style: theme.textTheme.titleSmall,
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius:
                                BorderRadius.circular(AppTokens.radiusPill),
                          ),
                          child: Text(
                            '$totalBookmarks',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.onPrimaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    if (totalBookmarks == 0)
                      Text(
                        'No saved bookmarks yet. Bookmark topics or modules to access them here.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      )
                    else ...[
                      for (final module in savedModules.take(2))
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          leading: Icon(module.icon, color: colors.primary),
                          title: Text(module.title),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: module.screenBuilder,
                              ),
                            );
                          },
                        ),
                      for (final topic in savedTopics.take(2))
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          leading:
                              Icon(topic.category.icon, color: colors.primary),
                          title: Text(topic.title),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => TopicDetailScreen(
                                  topic: topic,
                                  appState: appState,
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ],
                ),
              ),
            ),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    secondary: Icon(
                      appState.notificationsEnabled
                          ? Icons.notifications_active_rounded
                          : Icons.notifications_none_rounded,
                      color: colors.primary,
                    ),
                    title: const Text('Learning Reminders'),
                    subtitle: const Text(
                      'Get helpful tenant-rights study tips & quiz nudges',
                    ),
                    value: appState.notificationsEnabled,
                    onChanged: (value) => _toggleNotifications(context, value),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppTokens.spaceLg,
                      0,
                      AppTokens.spaceLg,
                      AppTokens.spaceMd,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<ReminderFrequency>(
                        segments: [
                          for (final freq in ReminderFrequency.values)
                            ButtonSegment(
                              value: freq,
                              label: Text(freq.label),
                            ),
                        ],
                        selected: {appState.reminderFrequency},
                        onSelectionChanged: (selection) =>
                            appState.setReminderFrequency(selection.first),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: colors.outlineVariant),
                  ListTile(
                    leading: Icon(Icons.schedule_rounded, color: colors.primary),
                    title: const Text('Reminder Time'),
                    subtitle: Text(_formatReminderTime(context)),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _pickReminderTime(context),
                  ),
                  Divider(height: 1, color: colors.outlineVariant),
                  Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => _sendTestReminder(context),
                        icon: const Icon(Icons.send_rounded, size: 18),
                        label: const Text('Send Test Reminder'),
                      ),
                    ),
                  ),
                ],
              ),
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
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppTokens.spaceLg,
                      0,
                      AppTokens.spaceLg,
                      AppTokens.spaceMd,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.light,
                            icon: Icon(Icons.light_mode_rounded),
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            icon: Icon(Icons.dark_mode_rounded),
                            label: Text('Dark'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            icon: Icon(Icons.settings_brightness_rounded),
                            label: Text('System'),
                          ),
                        ],
                        selected: {appState.themeMode},
                        onSelectionChanged: (selection) =>
                            appState.setThemeMode(selection.first),
                      ),
                    ),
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

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog({
    required this.initialName,
    required this.initialEmail,
  });

  final String initialName;
  final String initialEmail;

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: AppTokens.spaceMd),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(
            (name: _nameController.text, email: _emailController.text),
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _MetricBox extends StatelessWidget {
  const _MetricBox({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
      ),
      child: Column(
        children: [
          Text(value, style: theme.textTheme.titleMedium),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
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
