// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cycle_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cycleDataSource)
final cycleDataSourceProvider = CycleDataSourceProvider._();

final class CycleDataSourceProvider
    extends
        $FunctionalProvider<CycleDataSource, CycleDataSource, CycleDataSource>
    with $Provider<CycleDataSource> {
  CycleDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cycleDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cycleDataSourceHash();

  @$internal
  @override
  $ProviderElement<CycleDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CycleDataSource create(Ref ref) {
    return cycleDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CycleDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CycleDataSource>(value),
    );
  }
}

String _$cycleDataSourceHash() => r'5b555255930dfbec966e26a4e3a4d02c841e405b';

@ProviderFor(cycleRepository)
final cycleRepositoryProvider = CycleRepositoryProvider._();

final class CycleRepositoryProvider
    extends
        $FunctionalProvider<CycleRepository, CycleRepository, CycleRepository>
    with $Provider<CycleRepository> {
  CycleRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cycleRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cycleRepositoryHash();

  @$internal
  @override
  $ProviderElement<CycleRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CycleRepository create(Ref ref) {
    return cycleRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CycleRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CycleRepository>(value),
    );
  }
}

String _$cycleRepositoryHash() => r'600afbf2f7fd810eb7cb57373f93a97f22d7b9bd';

@ProviderFor(cycleProfiles)
final cycleProfilesProvider = CycleProfilesProvider._();

final class CycleProfilesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CycleProfile>>,
          List<CycleProfile>,
          Stream<List<CycleProfile>>
        >
    with
        $FutureModifier<List<CycleProfile>>,
        $StreamProvider<List<CycleProfile>> {
  CycleProfilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cycleProfilesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cycleProfilesHash();

  @$internal
  @override
  $StreamProviderElement<List<CycleProfile>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CycleProfile>> create(Ref ref) {
    return cycleProfiles(ref);
  }
}

String _$cycleProfilesHash() => r'd5c2d9fbeeba8b712d35697f1aee68f5339cb901';

@ProviderFor(ActiveCycleProfileIdController)
final activeCycleProfileIdControllerProvider =
    ActiveCycleProfileIdControllerProvider._();

final class ActiveCycleProfileIdControllerProvider
    extends $NotifierProvider<ActiveCycleProfileIdController, String?> {
  ActiveCycleProfileIdControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeCycleProfileIdControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeCycleProfileIdControllerHash();

  @$internal
  @override
  ActiveCycleProfileIdController create() => ActiveCycleProfileIdController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$activeCycleProfileIdControllerHash() =>
    r'7c22f6d17e3c2a6a5349de143bc884fe609029ce';

abstract class _$ActiveCycleProfileIdController extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(activeCycleProfile)
final activeCycleProfileProvider = ActiveCycleProfileProvider._();

final class ActiveCycleProfileProvider
    extends $FunctionalProvider<CycleProfile?, CycleProfile?, CycleProfile?>
    with $Provider<CycleProfile?> {
  ActiveCycleProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeCycleProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeCycleProfileHash();

  @$internal
  @override
  $ProviderElement<CycleProfile?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CycleProfile? create(Ref ref) {
    return activeCycleProfile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CycleProfile? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CycleProfile?>(value),
    );
  }
}

String _$activeCycleProfileHash() =>
    r'aa7674cd5124f27bdbd3e98c315b104566841dcd';

@ProviderFor(cycleLogsForProfile)
final cycleLogsForProfileProvider = CycleLogsForProfileFamily._();

final class CycleLogsForProfileProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CycleLog>>,
          List<CycleLog>,
          Stream<List<CycleLog>>
        >
    with $FutureModifier<List<CycleLog>>, $StreamProvider<List<CycleLog>> {
  CycleLogsForProfileProvider._({
    required CycleLogsForProfileFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'cycleLogsForProfileProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cycleLogsForProfileHash();

  @override
  String toString() {
    return r'cycleLogsForProfileProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<CycleLog>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CycleLog>> create(Ref ref) {
    final argument = this.argument as String;
    return cycleLogsForProfile(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CycleLogsForProfileProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cycleLogsForProfileHash() =>
    r'9ce23bdce1e2d90a2e8b71a2cdd39e7c7b1fa57c';

final class CycleLogsForProfileFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<CycleLog>>, String> {
  CycleLogsForProfileFamily._()
    : super(
        retry: null,
        name: r'cycleLogsForProfileProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CycleLogsForProfileProvider call(String profileId) =>
      CycleLogsForProfileProvider._(argument: profileId, from: this);

  @override
  String toString() => r'cycleLogsForProfileProvider';
}

@ProviderFor(activeCyclePrediction)
final activeCyclePredictionProvider = ActiveCyclePredictionProvider._();

final class ActiveCyclePredictionProvider
    extends
        $FunctionalProvider<
          AsyncValue<CyclePrediction?>,
          AsyncValue<CyclePrediction?>,
          AsyncValue<CyclePrediction?>
        >
    with $Provider<AsyncValue<CyclePrediction?>> {
  ActiveCyclePredictionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeCyclePredictionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeCyclePredictionHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<CyclePrediction?>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<CyclePrediction?> create(Ref ref) {
    return activeCyclePrediction(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<CyclePrediction?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<CyclePrediction?>>(value),
    );
  }
}

String _$activeCyclePredictionHash() =>
    r'7567004a82e8e02d03bc6dc0793b55a1277e8ef0';
