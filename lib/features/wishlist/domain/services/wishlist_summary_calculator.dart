import 'package:vdzu/features/wishlist/domain/models/wishlist_filter.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';

/// Per-currency cost totals and item counts computed from wishlist items.
class WishlistCostSummary {
  const WishlistCostSummary({
    required this.wantedTotalsByCurrency,
    required this.purchasedTotalsByCurrency,
    required this.wantedCount,
    required this.purchasedCount,
  });

  final Map<String, double> wantedTotalsByCurrency;
  final Map<String, double> purchasedTotalsByCurrency;
  final int wantedCount;
  final int purchasedCount;

  int get totalCount => wantedCount + purchasedCount;
}

/// Pure Dart filtering, sorting, and multi-currency cost aggregation logic.
abstract final class WishlistSummaryCalculator {
  static List<WishlistItem> applyFiltersAndSort(
    List<WishlistItem> items,
    WishlistFilterState filter,
  ) {
    final normalizedQuery = filter.searchQuery.trim().toLowerCase();

    final filtered = items.where((item) {
      final matchesStatus = switch (filter.status) {
        WishlistStatusFilter.all => true,
        WishlistStatusFilter.wanted => !item.isPurchased,
        WishlistStatusFilter.purchased => item.isPurchased,
      };
      if (!matchesStatus) return false;

      if (filter.category != null &&
          filter.category!.isNotEmpty &&
          item.category != filter.category) {
        return false;
      }

      if (filter.priority != null && item.priority != filter.priority) {
        return false;
      }

      if (normalizedQuery.isNotEmpty) {
        final inTitle = item.title.toLowerCase().contains(normalizedQuery);
        final inStore = item.storeName.toLowerCase().contains(normalizedQuery);
        final inCat = item.category.toLowerCase().contains(normalizedQuery);
        if (!inTitle && !inStore && !inCat) return false;
      }

      return true;
    }).toList();

    filtered.sort((a, b) {
      return switch (filter.sortBy) {
        WishlistSortBy.priorityDesc => _comparePriorityDesc(a, b),
        WishlistSortBy.priceAsc => a.price.compareTo(b.price),
        WishlistSortBy.priceDesc => b.price.compareTo(a.price),
        WishlistSortBy.newestFirst => b.createdAt.compareTo(a.createdAt),
      };
    });

    return filtered;
  }

  static int _comparePriorityDesc(WishlistItem a, WishlistItem b) {
    final byRank = b.priority.rank.compareTo(a.priority.rank);
    if (byRank != 0) return byRank;
    return b.createdAt.compareTo(a.createdAt);
  }

  static WishlistCostSummary summarize(List<WishlistItem> items) {
    final wanted = <String, double>{};
    final purchased = <String, double>{};
    var wantedCount = 0;
    var purchasedCount = 0;

    for (final item in items) {
      final currency = item.currency.toUpperCase();
      if (item.isPurchased) {
        purchasedCount++;
        purchased[currency] = (purchased[currency] ?? 0) + item.price;
      } else {
        wantedCount++;
        wanted[currency] = (wanted[currency] ?? 0) + item.price;
      }
    }

    return WishlistCostSummary(
      wantedTotalsByCurrency: Map.unmodifiable(wanted),
      purchasedTotalsByCurrency: Map.unmodifiable(purchased),
      wantedCount: wantedCount,
      purchasedCount: purchasedCount,
    );
  }

  static List<String> extractCategories(List<WishlistItem> items) {
    final set = <String>{
      for (final item in items)
        if (item.category.trim().isNotEmpty) item.category.trim(),
    };
    return set.toList()..sort();
  }
}
