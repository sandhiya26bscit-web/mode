import 'package:material_ui/material_ui.dart';

import '../data/property_maintenance_data.dart';
import '../theme/app_theme.dart';

/// Dedicated learning module covering repairs, plumbing, electrical issues, and maintenance checklists.
class PropertyMaintenanceScreen extends StatefulWidget {
  const PropertyMaintenanceScreen({super.key});

  @override
  State<PropertyMaintenanceScreen> createState() =>
      _PropertyMaintenanceScreenState();
}

class _PropertyMaintenanceScreenState extends State<PropertyMaintenanceScreen> {
  final Set<String> _checkedIds = <String>{};

  void _toggleItem(String id) {
    setState(() {
      if (!_checkedIds.add(id)) {
        _checkedIds.remove(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Property Maintenance'),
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
                        Icons.handyman_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceMd),
                    Expanded(
                      child: Text(
                        'Repairs, Plumbing & Electrical',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  kMaintenanceOverviewText,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.spaceLg),
          for (var i = 0; i < kMaintenanceSections.length; i++) ...[
            _MaintenanceSectionCard(block: kMaintenanceSections[i]),
            if (i < kMaintenanceSections.length - 1)
              const SizedBox(height: AppTokens.spaceMd),
          ],
          const SizedBox(height: AppTokens.spaceLg),
          Row(
            children: [
              Icon(Icons.checklist_rounded, size: 18, color: colors.primary),
              const SizedBox(width: AppTokens.spaceSm),
              Text(
                'Maintenance Checklists',
                style: theme.textTheme.titleMedium,
              ),
              const Spacer(),
              Text(
                '${_checkedIds.length}/${kMaintenanceChecklistItems.length}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          for (var i = 0; i < kMaintenanceChecklistItems.length; i++) ...[
            Card(
              clipBehavior: Clip.antiAlias,
              child: CheckboxListTile(
                value: _checkedIds.contains(kMaintenanceChecklistItems[i].id),
                onChanged: (_) =>
                    _toggleItem(kMaintenanceChecklistItems[i].id),
                title: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius:
                            BorderRadius.circular(AppTokens.radiusPill),
                      ),
                      child: Text(
                        kMaintenanceChecklistItems[i].area,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceSm),
                    Expanded(
                      child: Text(
                        kMaintenanceChecklistItems[i].title,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: AppTokens.spaceXs),
                  child: Text(
                    kMaintenanceChecklistItems[i].detail,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
            if (i < kMaintenanceChecklistItems.length - 1)
              const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _MaintenanceSectionCard extends StatelessWidget {
  const _MaintenanceSectionCard({required this.block});

  final MaintenanceTopicBlock block;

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
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  ),
                  child: Icon(
                    block.icon,
                    size: 18,
                    color: colors.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: AppTokens.spaceMd),
                Expanded(
                  child: Text(block.title, style: theme.textTheme.titleSmall),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Text(block.summary, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppTokens.spaceMd),
            for (var i = 0; i < block.actionSteps.length; i++)
              Padding(
                padding: EdgeInsets.only(
                  bottom: i == block.actionSteps.length - 1 ? 0 : 8,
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
                        block.actionSteps[i],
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
                block.urgencyNote,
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
