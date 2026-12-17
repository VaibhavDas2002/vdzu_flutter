import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/core/utils/currency_formatter.dart';
import 'package:vdzu/features/wishlist/domain/services/wishlist_summary_calculator.dart';

/// Displays total estimated cost for wanted vs. purchased items per currency.
class WishlistCostSummaryCard extends StatelessWidget {
  const WishlistCostSummaryCard({super.key, required this.summary});

  final WishlistCostSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final wantedEntries = summary.wantedTotalsByCurrency.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final purchasedEntries = summary.purchasedTotalsByCurrency.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final headlineText = wantedEntries.isEmpty
        ? CurrencyFormatter.format(0, AppConstants.defaultCurrency)
        : CurrencyFormatter.format(
            wantedEntries.first.value,
            wantedEntries.first.key,
          );

    return Card(
      color: colorScheme.primaryContainer.withValues(alpha: 0.35),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.wishlistAccent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: AppColors.wishlistAccent,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Estimated Wishlist Total',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  '${summary.wantedCount} wanted • ${summary.purchasedCount} bought',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              headlineText,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            if (wantedEntries.length > 1 || purchasedEntries.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final entry in wantedEntries.skip(1))
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(
                        'Wanted: ${CurrencyFormatter.format(entry.value, entry.key)}',
                      ),
                    ),
                  for (final entry in purchasedEntries)
                    Chip(
                      visualDensity: VisualDensity.compact,
                      avatar: const Icon(Icons.check_circle_outline, size: 16),
                      label: Text(
                        'Purchased: ${CurrencyFormatter.format(entry.value, entry.key)}',
                      ),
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
