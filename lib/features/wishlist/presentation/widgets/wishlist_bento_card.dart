import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/core/utils/currency_formatter.dart';
import 'package:vdzu/core/widgets/bento_card.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_filter.dart';
import 'package:vdzu/features/wishlist/domain/services/wishlist_summary_calculator.dart';
import 'package:vdzu/features/wishlist/presentation/providers/wishlist_providers.dart';

/// Home Dashboard Bento summary card for the Wishlist Tracker module.
class WishlistBentoCard extends ConsumerWidget {
  const WishlistBentoCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(wishlistItemsProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BentoCard(
      title: 'Wishlist',
      icon: Icons.shopping_bag_rounded,
      accentColor: AppColors.wishlistAccent,
      onTap: () => context.go('/wishlist'),
      child: itemsAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: LinearProgressIndicator(),
        ),
        error: (err, _) => Text(
          err.toString(),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.error),
        ),
        data: (items) {
          final summary = WishlistSummaryCalculator.summarize(items);
          final topWanted = WishlistSummaryCalculator.applyFiltersAndSort(
            items,
            const WishlistFilterState(
              status: WishlistStatusFilter.wanted,
              sortBy: WishlistSortBy.priorityDesc,
            ),
          ).take(2).toList();

          if (items.isEmpty) {
            return Text(
              'Save items you want to buy, track prices, and launch store links quickly.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            );
          }

          final totalText = summary.wantedTotalsByCurrency.isEmpty
              ? CurrencyFormatter.format(0, AppConstants.defaultCurrency)
              : CurrencyFormatter.format(
                  summary.wantedTotalsByCurrency.values.first,
                  summary.wantedTotalsByCurrency.keys.first,
                );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    totalText,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${summary.wantedCount} wanted',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (topWanted.isEmpty)
                Text(
                  'All wishlist items purchased!',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.wishlistAccent,
                    fontWeight: FontWeight.w600,
                  ),
                )
              else
                for (final item in topWanted)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.circle,
                          size: 7,
                          color: AppColors.wishlistAccent,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          CurrencyFormatter.format(item.price, item.currency),
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
