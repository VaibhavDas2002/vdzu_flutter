// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_registry.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(featureRegistry)
final featureRegistryProvider = FeatureRegistryProvider._();

final class FeatureRegistryProvider
    extends
        $FunctionalProvider<FeatureRegistry, FeatureRegistry, FeatureRegistry>
    with $Provider<FeatureRegistry> {
  FeatureRegistryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'featureRegistryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$featureRegistryHash();

  @$internal
  @override
  $ProviderElement<FeatureRegistry> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FeatureRegistry create(Ref ref) {
    return featureRegistry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeatureRegistry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeatureRegistry>(value),
    );
  }
}

String _$featureRegistryHash() => r'18258a28217abe6367c07404fde521197a6e53fe';
