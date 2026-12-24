import 'package:material_ui/material_ui.dart';

import '../data/rent_payments_data.dart';
import '../theme/app_theme.dart';

/// Dedicated learning module covering due dates, receipts, payment methods, and late payments.
class RentPaymentsScreen extends StatelessWidget {
  const RentPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rent Payments'),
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
                        Icons.payments_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceMd),
                    Expanded(
                      child: Text(
                        'Rent Payments & Receipts',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  kRentPaymentOverviewText,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.spaceLg),
          for (var i = 0; i < kRentPaymentSections.length; i++) ...[
            _RentPaymentCard(block: kRentPaymentSections[i]),
            if (i < kRentPaymentSections.length - 1)
              const SizedBox(height: AppTokens.spaceMd),
          ],
          const SizedBox(height: AppTokens.spaceLg),
          Row(
            children: [
              Icon(Icons.fact_check_rounded, size: 18, color: colors.primary),
              const SizedBox(width: AppTokens.spaceSm),
              Text(
                'Sample Payment Records',
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          for (var i = 0; i < kPaymentRecordExamples.length; i++) ...[
            _RecordExampleCard(example: kPaymentRecordExamples[i]),
            if (i < kPaymentRecordExamples.length - 1)
              const SizedBox(height: AppTokens.spaceMd),
          ],
        ],
      ),
    );
  }
}

class _RentPaymentCard extends StatelessWidget {
  const _RentPaymentCard({required this.block});

  final RentPaymentBlock block;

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
            for (var i = 0; i < block.keyPoints.length; i++)
              Padding(
                padding: EdgeInsets.only(
                  bottom: i == block.keyPoints.length - 1 ? 0 : 8,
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
                        block.keyPoints[i],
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
                block.practicalTip,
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

class _RecordExampleCard extends StatelessWidget {
  const _RecordExampleCard({required this.example});

  final PaymentRecordExample example;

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
            Text(example.method, style: theme.textTheme.titleSmall),
            const SizedBox(height: AppTokens.spaceSm),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Text(
                example.sampleNote,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spaceSm),
            Text(
              example.whyItHelps,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
