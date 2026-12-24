import 'package:material_ui/material_ui.dart';

import '../data/tenant_rights_data.dart';
import '../theme/app_theme.dart';

/// Dedicated learning module explaining tenant rights and responsibilities with simple examples.
class TenantRightsScreen extends StatelessWidget {
  const TenantRightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tenant Rights'),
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
                        Icons.shield_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceMd),
                    Expanded(
                      child: Text(
                        'Tenant Rights & Responsibilities',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  kTenantRightsOverviewText,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.spaceLg),
          Row(
            children: [
              Icon(Icons.verified_user_rounded, size: 18, color: colors.primary),
              const SizedBox(width: AppTokens.spaceSm),
              Text('Your Tenant Rights', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          for (var i = 0; i < kTenantRightsList.length; i++) ...[
            _RightOrDutyCard(item: kTenantRightsList[i], isRight: true),
            if (i < kTenantRightsList.length - 1)
              const SizedBox(height: AppTokens.spaceMd),
          ],
          const SizedBox(height: AppTokens.spaceLg),
          Row(
            children: [
              Icon(Icons.handshake_rounded, size: 18, color: colors.primary),
              const SizedBox(width: AppTokens.spaceSm),
              Text(
                'Your Responsibilities',
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          for (var i = 0; i < kTenantResponsibilitiesList.length; i++) ...[
            _RightOrDutyCard(
              item: kTenantResponsibilitiesList[i],
              isRight: false,
            ),
            if (i < kTenantResponsibilitiesList.length - 1)
              const SizedBox(height: AppTokens.spaceMd),
          ],
        ],
      ),
    );
  }
}

class _RightOrDutyCard extends StatelessWidget {
  const _RightOrDutyCard({
    required this.item,
    required this.isRight,
  });

  final TenantRightItem item;
  final bool isRight;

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
                    color: isRight
                        ? colors.primaryContainer
                        : colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  ),
                  child: Icon(
                    item.icon,
                    size: 18,
                    color: isRight
                        ? colors.onPrimaryContainer
                        : colors.onSecondaryContainer,
                  ),
                ),
                const SizedBox(width: AppTokens.spaceMd),
                Expanded(
                  child: Text(item.title, style: theme.textTheme.titleSmall),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Text(item.simpleExplanation, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppTokens.spaceMd),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: colors.secondaryContainer.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Text(item.example, style: theme.textTheme.bodySmall),
            ),
          ],
        ),
      ),
    );
  }
}
