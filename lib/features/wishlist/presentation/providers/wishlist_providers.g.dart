// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(wishlistDataSource)
final wishlistDataSourceProvider = WishlistDataSourceProvider._();

final class WishlistDataSourceProvider
    extends
        $FunctionalProvider<
          WishlistDataSource,
          WishlistDataSource,
          WishlistDataSource
        >
    with $Provider<WishlistDataSource> {
  WishlistDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wishlistDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wishlistDataSourceHash();

  @$internal
  @override
  $ProviderElement<WishlistDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WishlistDataSource create(Ref ref) {
    return wishlistDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WishlistDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WishlistDataSource>(value),
    );
  }
}

String _$wishlistDataSourceHash() =>
    r'c5bee6e4601029ce3ae32b7f194029fcc88a0d90';

@ProviderFor(wishlistRepository)
final wishlistRepositoryProvider = WishlistRepositoryProvider._();

final class WishlistRepositoryProvider
    extends
        $FunctionalProvider<
          WishlistRepository,
          WishlistRepository,
          WishlistRepository
        >
    with $Provider<WishlistRepository> {
  WishlistRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wishlistRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wishlistRepositoryHash();

  @$internal
  @override
  $ProviderElement<WishlistRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WishlistRepository create(Ref ref) {
    return wishlistRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WishlistRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WishlistRepository>(value),
    );
  }
}

String _$wishlistRepositoryHash() =>
    r'87bf56faf6fe7e1a4a15001b1a967d68f685e335';

@ProviderFor(wishlistItems)
final wishlistItemsProvider = WishlistItemsProvider._();

final class WishlistItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WishlistItem>>,
          List<WishlistItem>,
          Stream<List<WishlistItem>>
        >
    with
        $FutureModifier<List<WishlistItem>>,
        $StreamProvider<List<WishlistItem>> {
  WishlistItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wishlistItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wishlistItemsHash();

  @$internal
  @override
  $StreamProviderElement<List<WishlistItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<WishlistItem>> create(Ref ref) {
    return wishlistItems(ref);
  }
}

String _$wishlistItemsHash() => r'ee280ff2b9f7dd96b4468966d2a52bba906d304d';

@ProviderFor(WishlistFilterController)
final wishlistFilterControllerProvider = WishlistFilterControllerProvider._();

final class WishlistFilterControllerProvider
    extends $NotifierProvider<WishlistFilterController, WishlistFilterState> {
  WishlistFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wishlistFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wishlistFilterControllerHash();

  @$internal
  @override
  WishlistFilterController create() => WishlistFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WishlistFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WishlistFilterState>(value),
    );
  }
}

String _$wishlistFilterControllerHash() =>
    r'a3ed22b5318d70481965c835138c0ed469b7d735';

abstract class _$WishlistFilterController
    extends $Notifier<WishlistFilterState> {
  WishlistFilterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WishlistFilterState, WishlistFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WishlistFilterState, WishlistFilterState>,
              WishlistFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(filteredWishlistItems)
final filteredWishlistItemsProvider = FilteredWishlistItemsProvider._();

final class FilteredWishlistItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WishlistItem>>,
          AsyncValue<List<WishlistItem>>,
          AsyncValue<List<WishlistItem>>
        >
    with $Provider<AsyncValue<List<WishlistItem>>> {
  FilteredWishlistItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredWishlistItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredWishlistItemsHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<List<WishlistItem>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<WishlistItem>> create(Ref ref) {
    return filteredWishlistItems(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<WishlistItem>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<WishlistItem>>>(
        value,
      ),
    );
  }
}

String _$filteredWishlistItemsHash() =>
    r'f367a1a6611210b702979cde421c341e9fb6bfbc';

@ProviderFor(wishlistCostSummary)
final wishlistCostSummaryProvider = WishlistCostSummaryProvider._();

final class WishlistCostSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<WishlistCostSummary>,
          AsyncValue<WishlistCostSummary>,
          AsyncValue<WishlistCostSummary>
        >
    with $Provider<AsyncValue<WishlistCostSummary>> {
  WishlistCostSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wishlistCostSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wishlistCostSummaryHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<WishlistCostSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<WishlistCostSummary> create(Ref ref) {
    return wishlistCostSummary(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<WishlistCostSummary> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<WishlistCostSummary>>(
        value,
      ),
    );
  }
}

String _$wishlistCostSummaryHash() =>
    r'a5016ac27b1a26e77210cda8b6d78eb1d8b086a2';
