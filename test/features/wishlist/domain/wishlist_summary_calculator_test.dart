import 'package:flutter_test/flutter_test.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_filter.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';
import 'package:vdzu/features/wishlist/domain/services/wishlist_summary_calculator.dart';

void main() {
  final sampleItems = [
    WishlistItem(
      id: '1',
      title: 'Mechanical Keyboard',
      storeName: 'Keychron',
      price: 8500,
      currency: 'INR',
      priority: WishlistPriority.high,
      category: 'Electronics',
      isPurchased: false,
      createdAt: DateTime(2026, 1, 10),
    ),
    WishlistItem(
      id: '2',
      title: 'Linen Shirt',
      storeName: 'Uniqlo',
      price: 2990,
      currency: 'INR',
      priority: WishlistPriority.low,
      category: 'Fashion',
      isPurchased: false,
      createdAt: DateTime(2026, 1, 12),
    ),
    WishlistItem(
      id: '3',
      title: 'Kindle Paperwhite',
      storeName: 'Amazon',
      price: 150,
      currency: 'USD',
      priority: WishlistPriority.medium,
      category: 'Electronics',
      isPurchased: true,
      createdAt: DateTime(2026, 1, 15),
    ),
  ];

  group('WishlistSummaryCalculator', () {
    test('summarizes wanted and purchased totals separately per currency', () {
      final summary = WishlistSummaryCalculator.summarize(sampleItems);

      expect(summary.wantedCount, 2);
      expect(summary.purchasedCount, 1);
      expect(summary.wantedTotalsByCurrency, {'INR': 11490.0});
      expect(summary.purchasedTotalsByCurrency, {'USD': 150.0});
    });

    test('filters by status, category, priority and search query', () {
      final filtered = WishlistSummaryCalculator.applyFiltersAndSort(
        sampleItems,
        const WishlistFilterState(
          status: WishlistStatusFilter.all,
          category: 'Electronics',
          priority: WishlistPriority.medium,
          searchQuery: 'kindle',
        ),
      );

      expect(filtered.map((e) => e.id).toList(), ['3']);
    });

    test('sorts by priority descending and price ascending', () {
      final byPriority = WishlistSummaryCalculator.applyFiltersAndSort(
        sampleItems,
        const WishlistFilterState(
          status: WishlistStatusFilter.all,
          sortBy: WishlistSortBy.priorityDesc,
        ),
      );
      expect(byPriority.map((e) => e.id).toList(), ['1', '3', '2']);

      final byPriceAsc = WishlistSummaryCalculator.applyFiltersAndSort(
        sampleItems,
        const WishlistFilterState(
          status: WishlistStatusFilter.all,
          sortBy: WishlistSortBy.priceAsc,
        ),
      );
      expect(byPriceAsc.map((e) => e.id).toList(), ['3', '2', '1']);
    });
  });
}
