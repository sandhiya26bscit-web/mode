import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../models/legal_topic.dart';
import '../theme/app_theme.dart';

/// Concise searchable glossary and red-flag reference for tenants.
class ReferenceScreen extends StatefulWidget {
  const ReferenceScreen({super.key});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  final TextEditingController _filterController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _filterController.dispose();
    super.dispose();
  }

  List<QuickReferenceItem> get _filteredReferences {
    final normalized = _query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return kQuickReferences;
    }
    return kQuickReferences.where((item) {
      final text =
          '${item.term} ${item.category.label} ${item.plainMeaning} ${item.keyTakeaway}'
              .toLowerCase();
      return text.contains(normalized);
    }).toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final items = _filteredReferences;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppTokens.spaceLg,
        AppTokens.spaceLg,
        AppTokens.spaceLg,
        AppTokens.spaceXl,
      ),
      children: [
        Card(
          color: colors.errorContainer.withValues(alpha: 0.35),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: colors.error),
                    const SizedBox(width: AppTokens.spaceSm),
                    Text(
                      'Common Tenant Red Flags',
                      style: theme.textTheme.titleSmall,
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  '• Cash rent without a written receipt\n'
                  '• Unrecorded pre-existing damage at move-in\n'
                  '• Verbal repair promises left out of the lease\n'
                  '• Threats of lockouts or utility shutoffs without a court order',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        TextField(
          controller: _filterController,
          decoration: InputDecoration(
            hintText: 'Filter legal terms (e.g., deposit, notice, quiet)...',
            prefixIcon: Icon(Icons.search_rounded, color: colors.primary),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close_rounded),
                    tooltip: 'Clear filter',
                    onPressed: () {
                      _filterController.clear();
                      setState(() => _query = '');
                    },
                  ),
          ),
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        if (items.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppTokens.spaceXl),
              child: Center(
                child: Text(
                  'No quick-reference terms match "$_query".',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          )
        else
          for (var i = 0; i < items.length; i++) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            items[i].term,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceSm),
                        Chip(
                          label: Text(items[i].category.shortLabel),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    Text(
                      items[i].plainMeaning,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppTokens.spaceMd),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.verified_outlined,
                            size: 16,
                            color: colors.primary,
                          ),
                          const SizedBox(width: AppTokens.spaceSm),
                          Expanded(
                            child: Text(
                              'Key Takeaway: ${items[i].keyTakeaway}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (i < items.length - 1) const SizedBox(height: AppTokens.spaceMd),
          ],
      ],
    );
  }
}
