import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';

part 'wishlist_filter.freezed.dart';

enum WishlistStatusFilter {
  all('All'),
  wanted('Wanted'),
  purchased('Purchased');

  const WishlistStatusFilter(this.label);

  final String label;
}

enum WishlistSortBy {
  priorityDesc('Priority'),
  priceAsc('Price: Low-High'),
  priceDesc('Price: High-Low'),
  newestFirst('Newest');

  const WishlistSortBy(this.label);

  final String label;
}

@freezed
abstract class WishlistFilterState with _$WishlistFilterState {
  const factory WishlistFilterState({
    @Default(WishlistStatusFilter.wanted) WishlistStatusFilter status,
    String? category,
    WishlistPriority? priority,
    @Default(WishlistSortBy.priorityDesc) WishlistSortBy sortBy,
    @Default('') String searchQuery,
  }) = _WishlistFilterState;
}
