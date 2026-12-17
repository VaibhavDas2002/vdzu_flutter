import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/extensions/context_extensions.dart';
import 'package:vdzu/core/router/route_names.dart';
import 'package:vdzu/core/services/url_launcher_service.dart';
import 'package:vdzu/core/widgets/async_value_widget.dart';
import 'package:vdzu/core/widgets/confirmation_dialog.dart';
import 'package:vdzu/core/widgets/empty_state_view.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';
import 'package:vdzu/features/wishlist/domain/services/wishlist_summary_calculator.dart';
import 'package:vdzu/features/wishlist/presentation/providers/wishlist_providers.dart';
import 'package:vdzu/features/wishlist/presentation/widgets/wishlist_cost_summary_card.dart';
import 'package:vdzu/features/wishlist/presentation/widgets/wishlist_filter_bar.dart';
import 'package:vdzu/features/wishlist/presentation/widgets/wishlist_item_tile.dart';

/// Main Wishlist Tracker & Store screen with cost summary, filters, and CRUD.
class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allItemsAsync = ref.watch(wishlistItemsProvider);
    final filteredAsync = ref.watch(filteredWishlistItemsProvider);
    final summaryAsync = ref.watch(wishlistCostSummaryProvider);
    final filter = ref.watch(wishlistFilterControllerProvider);
    final filterCtrl = ref.read(wishlistFilterControllerProvider.notifier);
    final user = ref.watch(currentUserProvider);

    final categories = WishlistSummaryCalculator.extractCategories(
      allItemsAsync.value ?? const [],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push(RouteNames.settingsPath),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/wishlist/add'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Item'),
      ),
      body: AsyncValueWidget<List<WishlistItem>>(
        value: filteredAsync,
        onRetry: () => ref.invalidate(wishlistItemsProvider),
        data: (items) {
          final allCount = allItemsAsync.value?.length ?? 0;

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (summaryAsync.value != null) ...[
                        WishlistCostSummaryCard(summary: summaryAsync.value!),
                        const SizedBox(height: 14),
                      ],
                      TextField(
                        decoration: const InputDecoration(
                          hintText: 'Search wishlist by title, store, or category',
                          prefixIcon: Icon(Icons.search_rounded),
                        ),
                        onChanged: filterCtrl.setSearchQuery,
                      ),
                      const SizedBox(height: 12),
                      WishlistFilterBar(
                        filter: filter,
                        categories: categories,
                        onStatusChanged: filterCtrl.setStatus,
                        onCategoryChanged: filterCtrl.setCategory,
                        onPriorityChanged: filterCtrl.setPriority,
                        onSortChanged: filterCtrl.setSortBy,
                        onReset: filterCtrl.resetFilters,
                      ),
                    ],
                  ),
                ),
              ),
              if (allCount == 0)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyStateView(
                    icon: Icons.shopping_bag_outlined,
                    title: 'Your wishlist is empty',
                    subtitle:
                        'Add products, compare prices, and jump straight to store links anytime.',
                    actionLabel: 'Add First Item',
                    onAction: () => context.push('/wishlist/add'),
                  ),
                )
              else if (items.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyStateView(
                    icon: Icons.filter_list_off_rounded,
                    title: 'No matching items',
                    subtitle:
                        'Try adjusting your status, priority, or category filters.',
                    actionLabel: 'Reset Filters',
                    onAction: filterCtrl.resetFilters,
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                  sliver: SliverList.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return WishlistItemTile(
                        item: item,
                        onTap: () => context.push(
                          '/wishlist/edit/${item.id}',
                          extra: item,
                        ),
                        onTogglePurchased: (value) async {
                          if (user == null) return;
                          try {
                            await ref
                                .read(wishlistRepositoryProvider)
                                .togglePurchased(
                                  user.uid,
                                  item.id,
                                  isPurchased: value,
                                );
                          } catch (err) {
                            if (context.mounted) {
                              context.showSnackBar(
                                err.toString(),
                                isError: true,
                              );
                            }
                          }
                        },
                        onLaunchUrl:
                            (item.productUrl != null &&
                                item.productUrl!.trim().isNotEmpty)
                            ? () async {
                                final ok = await ref
                                    .read(urlLauncherServiceProvider)
                                    .openExternalUrl(item.productUrl!);
                                if (!ok && context.mounted) {
                                  context.showSnackBar(
                                    'Could not open product link.',
                                    isError: true,
                                  );
                                }
                              }
                            : null,
                        onDelete: () async {
                          if (user == null) return;
                          final confirmed = await showConfirmationDialog(
                            context,
                            title: 'Delete "${item.title}"?',
                            message:
                                'This removes the item permanently from your wishlist.',
                            confirmLabel: 'Delete',
                            isDestructive: true,
                          );
                          if (!confirmed) return;
                          try {
                            await ref
                                .read(wishlistRepositoryProvider)
                                .deleteItem(user.uid, item.id);
                          } catch (err) {
                            if (context.mounted) {
                              context.showSnackBar(
                                err.toString(),
                                isError: true,
                              );
                            }
                          }
                        },
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
