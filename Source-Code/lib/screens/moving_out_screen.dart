import 'package:material_ui/material_ui.dart';

import '../data/moving_out_data.dart';
import '../theme/app_theme.dart';

/// Dedicated learning module covering notice communication, inspections, final payments, and returning keys.
class MovingOutScreen extends StatefulWidget {
  const MovingOutScreen({super.key});

  @override
  State<MovingOutScreen> createState() => _MovingOutScreenState();
}

class _MovingOutScreenState extends State<MovingOutScreen> {
  final Set<String> _completedStepIds = <String>{};

  void _toggleStep(String id) {
    setState(() {
      if (!_completedStepIds.add(id)) {
        _completedStepIds.remove(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Moving Out'),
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
                        Icons.luggage_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceMd),
                    Expanded(
                      child: Text(
                        'Notice, Inspections & Key Handover',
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
                        '${_completedStepIds.length}/${kMovingOutSteps.length}',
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
                  kMovingOutOverviewText,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.spaceLg),
          for (var i = 0; i < kMovingOutSteps.length; i++) ...[
            _MovingOutStepCard(
              step: kMovingOutSteps[i],
              isDone: _completedStepIds.contains(kMovingOutSteps[i].id),
              onToggleDone: () => _toggleStep(kMovingOutSteps[i].id),
            ),
            if (i < kMovingOutSteps.length - 1)
              const SizedBox(height: AppTokens.spaceMd),
          ],
          const SizedBox(height: AppTokens.spaceLg),
          Card(
            color: colors.primaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(AppTokens.spaceLg),
              child: Row(
                children: [
                  Icon(Icons.verified_rounded, color: colors.primary),
                  const SizedBox(width: AppTokens.spaceMd),
                  Expanded(
                    child: Text(
                      'Tap the check icon on each stage as you complete your move-out.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MovingOutStepCard extends StatelessWidget {
  const _MovingOutStepCard({
    required this.step,
    required this.isDone,
    required this.onToggleDone,
  });

  final MovingOutStep step;
  final bool isDone;
  final VoidCallback onToggleDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: colors.primary,
                  child: Text(
                    '${step.stepNumber}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: AppTokens.spaceSm),
                Icon(step.icon, size: 18, color: colors.primary),
                const SizedBox(width: AppTokens.spaceSm),
                Expanded(
                  child: Text(step.title, style: theme.textTheme.titleSmall),
                ),
                IconButton(
                  icon: Icon(
                    isDone
                        ? Icons.check_circle_rounded
                        : Icons.check_circle_outline_rounded,
                    color: isDone ? colors.primary : colors.onSurfaceVariant,
                  ),
                  tooltip: isDone ? 'Mark step pending' : 'Mark step done',
                  onPressed: onToggleDone,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceSm),
            Text(step.summary, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppTokens.spaceMd),
            for (var i = 0; i < step.checklistPoints.length; i++)
              Padding(
                padding: EdgeInsets.only(
                  bottom: i == step.checklistPoints.length - 1 ? 0 : 8,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      size: 16,
                      color: colors.primary,
                    ),
                    const SizedBox(width: AppTokens.spaceSm),
                    Expanded(
                      child: Text(
                        step.checklistPoints[i],
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: AppTokens.spaceMd),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: colors.secondaryContainer.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Text(
                step.practicalTip,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
