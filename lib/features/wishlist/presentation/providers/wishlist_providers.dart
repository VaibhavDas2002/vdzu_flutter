import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vdzu/core/services/firestore_service.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/wishlist/data/wishlist_repository.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_filter.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';
import 'package:vdzu/features/wishlist/domain/services/wishlist_summary_calculator.dart';

part 'wishlist_providers.g.dart';

@Riverpod(keepAlive: true)
WishlistDataSource wishlistDataSource(Ref ref) {
  return FirestoreWishlistDataSource(ref.watch(firebaseFirestoreProvider));
}

@Riverpod(keepAlive: true)
WishlistRepository wishlistRepository(Ref ref) {
  return WishlistRepository(ref.watch(wishlistDataSourceProvider));
}

@riverpod
Stream<List<WishlistItem>> wishlistItems(Ref ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return Stream.value(const []);
  return ref.watch(wishlistRepositoryProvider).watchItems(user.uid);
}

@riverpod
class WishlistFilterController extends _$WishlistFilterController {
  @override
  WishlistFilterState build() => const WishlistFilterState();

  void setStatus(WishlistStatusFilter status) {
    state = state.copyWith(status: status);
  }

  void setCategory(String? category) {
    state = state.copyWith(category: category);
  }

  void setPriority(WishlistPriority? priority) {
    state = state.copyWith(priority: priority);
  }

  void setSortBy(WishlistSortBy sortBy) {
    state = state.copyWith(sortBy: sortBy);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void resetFilters() {
    state = const WishlistFilterState();
  }
}

@riverpod
AsyncValue<List<WishlistItem>> filteredWishlistItems(Ref ref) {
  final itemsAsync = ref.watch(wishlistItemsProvider);
  final filter = ref.watch(wishlistFilterControllerProvider);
  return itemsAsync.whenData(
    (items) => WishlistSummaryCalculator.applyFiltersAndSort(items, filter),
  );
}

@riverpod
AsyncValue<WishlistCostSummary> wishlistCostSummary(Ref ref) {
  final itemsAsync = ref.watch(wishlistItemsProvider);
  return itemsAsync.whenData(WishlistSummaryCalculator.summarize);
}
