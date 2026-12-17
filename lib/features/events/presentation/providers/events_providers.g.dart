// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(eventsDataSource)
final eventsDataSourceProvider = EventsDataSourceProvider._();

final class EventsDataSourceProvider
    extends
        $FunctionalProvider<
          EventsDataSource,
          EventsDataSource,
          EventsDataSource
        >
    with $Provider<EventsDataSource> {
  EventsDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventsDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventsDataSourceHash();

  @$internal
  @override
  $ProviderElement<EventsDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EventsDataSource create(Ref ref) {
    return eventsDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventsDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventsDataSource>(value),
    );
  }
}

String _$eventsDataSourceHash() => r'4ce2ceda3b376f96acaeab80faad5063b2f40978';

@ProviderFor(eventsRepository)
final eventsRepositoryProvider = EventsRepositoryProvider._();

final class EventsRepositoryProvider
    extends
        $FunctionalProvider<
          EventsRepository,
          EventsRepository,
          EventsRepository
        >
    with $Provider<EventsRepository> {
  EventsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventsRepositoryHash();

  @$internal
  @override
  $ProviderElement<EventsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EventsRepository create(Ref ref) {
    return eventsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventsRepository>(value),
    );
  }
}

String _$eventsRepositoryHash() => r'2c08f5373aa62e40ceef989bb603c9d1432e63c8';

@ProviderFor(googleCalendarSyncService)
final googleCalendarSyncServiceProvider = GoogleCalendarSyncServiceProvider._();

final class GoogleCalendarSyncServiceProvider
    extends
        $FunctionalProvider<
          GoogleCalendarSyncService,
          GoogleCalendarSyncService,
          GoogleCalendarSyncService
        >
    with $Provider<GoogleCalendarSyncService> {
  GoogleCalendarSyncServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'googleCalendarSyncServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$googleCalendarSyncServiceHash();

  @$internal
  @override
  $ProviderElement<GoogleCalendarSyncService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GoogleCalendarSyncService create(Ref ref) {
    return googleCalendarSyncService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoogleCalendarSyncService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoogleCalendarSyncService>(value),
    );
  }
}

String _$googleCalendarSyncServiceHash() =>
    r'7680da25384b89989df69922e3bb24b6a61ee072';

@ProviderFor(trackedEvents)
final trackedEventsProvider = TrackedEventsProvider._();

final class TrackedEventsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TrackedEvent>>,
          List<TrackedEvent>,
          Stream<List<TrackedEvent>>
        >
    with
        $FutureModifier<List<TrackedEvent>>,
        $StreamProvider<List<TrackedEvent>> {
  TrackedEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trackedEventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trackedEventsHash();

  @$internal
  @override
  $StreamProviderElement<List<TrackedEvent>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<TrackedEvent>> create(Ref ref) {
    return trackedEvents(ref);
  }
}

String _$trackedEventsHash() => r'f1c5421f914733419f7d3e44b3f225fbe6f0d84d';

@ProviderFor(sortedEventCountdowns)
final sortedEventCountdownsProvider = SortedEventCountdownsProvider._();

final class SortedEventCountdownsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<EventCountdown>>,
          AsyncValue<List<EventCountdown>>,
          AsyncValue<List<EventCountdown>>
        >
    with $Provider<AsyncValue<List<EventCountdown>>> {
  SortedEventCountdownsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sortedEventCountdownsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sortedEventCountdownsHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<List<EventCountdown>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<EventCountdown>> create(Ref ref) {
    return sortedEventCountdowns(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<EventCountdown>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<EventCountdown>>>(
        value,
      ),
    );
  }
}

String _$sortedEventCountdownsHash() =>
    r'4bb401ee068bf9a5fa2e4e2a906f585346d0b611';

@ProviderFor(CalendarSyncController)
final calendarSyncControllerProvider = CalendarSyncControllerProvider._();

final class CalendarSyncControllerProvider
    extends
        $NotifierProvider<
          CalendarSyncController,
          AsyncValue<CalendarSyncResult?>
        > {
  CalendarSyncControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarSyncControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarSyncControllerHash();

  @$internal
  @override
  CalendarSyncController create() => CalendarSyncController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<CalendarSyncResult?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<CalendarSyncResult?>>(
        value,
      ),
    );
  }
}

String _$calendarSyncControllerHash() =>
    r'5cf3a5bcd3d6cdfc79acd90996be8487821e2da1';

abstract class _$CalendarSyncController
    extends $Notifier<AsyncValue<CalendarSyncResult?>> {
  AsyncValue<CalendarSyncResult?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CalendarSyncResult?>,
              AsyncValue<CalendarSyncResult?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CalendarSyncResult?>,
                AsyncValue<CalendarSyncResult?>
              >,
              AsyncValue<CalendarSyncResult?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
