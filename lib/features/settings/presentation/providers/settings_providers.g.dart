// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CalendarTargetController)
final calendarTargetControllerProvider = CalendarTargetControllerProvider._();

final class CalendarTargetControllerProvider
    extends $NotifierProvider<CalendarTargetController, CalendarTargetMode> {
  CalendarTargetControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarTargetControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarTargetControllerHash();

  @$internal
  @override
  CalendarTargetController create() => CalendarTargetController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalendarTargetMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalendarTargetMode>(value),
    );
  }
}

String _$calendarTargetControllerHash() =>
    r'311805770705742e194b471d5ac534d2b17bea33';

abstract class _$CalendarTargetController
    extends $Notifier<CalendarTargetMode> {
  CalendarTargetMode build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CalendarTargetMode, CalendarTargetMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CalendarTargetMode, CalendarTargetMode>,
              CalendarTargetMode,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
