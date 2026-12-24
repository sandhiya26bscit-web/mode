import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/legal_references_data.dart';
import '../data/rentora_data.dart';
import '../theme/app_theme.dart';

/// Displays verified official government legal references with source names and links.
class LegalReferencesScreen extends StatelessWidget {
  const LegalReferencesScreen({super.key});

  Future<void> _copyUrl(BuildContext context, OfficialLegalReference ref) async {
    await Clipboard.setData(ClipboardData(text: ref.url));
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied link: ${ref.url}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal References'),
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
                        Icons.account_balance_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceMd),
                    Expanded(
                      child: Text(
                        'Official Government Sources',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  kLegalReferencesNote,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.spaceLg),
          for (var i = 0; i < kOfficialLegalReferences.length; i++) ...[
            _ReferenceSourceCard(
              reference: kOfficialLegalReferences[i],
              onCopyUrl: () => _copyUrl(context, kOfficialLegalReferences[i]),
            ),
            if (i < kOfficialLegalReferences.length - 1)
              const SizedBox(height: AppTokens.spaceMd),
          ],
          const SizedBox(height: AppTokens.spaceLg),
          Card(
            color: colors.primaryContainer.withValues(alpha: 0.4),
            child: Padding(
              padding: const EdgeInsets.all(AppTokens.spaceLg),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 18,
                    color: colors.primary,
                  ),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(
                    child: Text(
                      kLegalDisclaimer,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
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

class _ReferenceSourceCard extends StatelessWidget {
  const _ReferenceSourceCard({
    required this.reference,
    required this.onCopyUrl,
  });

  final OfficialLegalReference reference;
  final VoidCallback onCopyUrl;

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
            Chip(
              avatar: Icon(
                Icons.public_rounded,
                size: 15,
                color: colors.primary,
              ),
              label: Text(reference.jurisdiction),
              visualDensity: VisualDensity.compact,
            ),
            const SizedBox(height: AppTokens.spaceSm),
            Text(reference.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppTokens.spaceXs),
            Text(
              reference.sourceName,
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.primary,
              ),
            ),
            const SizedBox(height: AppTokens.spaceSm),
            Text(reference.summary, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppTokens.spaceSm),
            Text(
              reference.verifiedScope,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTokens.spaceMd,
                vertical: AppTokens.spaceSm,
              ),
              decoration: BoxDecoration(
                color: colors.secondaryContainer.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Row(
                children: [
                  Icon(Icons.link_rounded, size: 18, color: colors.primary),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(
                    child: SelectableText(
                      reference.url,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    tooltip: 'Copy official link',
                    onPressed: onCopyUrl,
                    visualDensity: VisualDensity.compact,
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
