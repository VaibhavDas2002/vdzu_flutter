import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/core/services/firestore_service.dart';
import 'package:vdzu/core/services/notification_service.dart';
import 'package:vdzu/core/theme/theme_provider.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/events/data/events_repository.dart';
import 'package:vdzu/features/events/data/google_calendar_service.dart';
import 'package:vdzu/features/events/domain/models/calendar_sync_result.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';
import 'package:vdzu/features/events/domain/services/event_countdown_calculator.dart';
import 'package:vdzu/features/settings/presentation/providers/settings_providers.dart';

part 'events_providers.g.dart';

@Riverpod(keepAlive: true)
EventsDataSource eventsDataSource(Ref ref) {
  return FirestoreEventsDataSource(ref.watch(firebaseFirestoreProvider));
}

@Riverpod(keepAlive: true)
EventsRepository eventsRepository(Ref ref) {
  return EventsRepository(ref.watch(eventsDataSourceProvider));
}

@Riverpod(keepAlive: true)
GoogleCalendarSyncService googleCalendarSyncService(Ref ref) {
  return GoogleCalendarSyncService(
    authRepository: ref.watch(authRepositoryProvider),
    eventsRepository: ref.watch(eventsRepositoryProvider),
    prefs: ref.watch(sharedPreferencesProvider),
  );
}

@riverpod
Stream<List<TrackedEvent>> trackedEvents(Ref ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return Stream.value(const []);
  return ref.watch(eventsRepositoryProvider).watchEvents(user.uid);
}

@riverpod
AsyncValue<List<EventCountdown>> sortedEventCountdowns(Ref ref) {
  final eventsAsync = ref.watch(trackedEventsProvider);
  return eventsAsync.whenData((events) {
    final sorted = EventCountdownCalculator.sortBySoonest(events);
    unawaited(_syncEventNotifications(ref, sorted));
    return sorted;
  });
}

Future<void> _syncEventNotifications(
  Ref ref,
  List<EventCountdown> countdowns,
) async {
  final notifications = ref.read(notificationServiceProvider);
  for (final item in countdowns) {
    if (item.isElapsed) continue;
    for (final offset in item.event.reminderOffsets) {
      final reminderDate = item.nextOccurrence.addCalendarDays(-offset);
      await notifications.scheduleEventReminder(
        eventId: item.event.id,
        title: item.event.title,
        reminderDate: reminderDate,
        offsetDays: offset,
      );
    }
  }
}

@riverpod
class CalendarSyncController extends _$CalendarSyncController {
  @override
  AsyncValue<CalendarSyncResult?> build() => const AsyncData(null);

  Future<CalendarSyncResult?> syncNow() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return null;

    final targetMode = ref.read(calendarTargetControllerProvider);
    state = const AsyncLoading();

    final result = await AsyncValue.guard(
      () => ref.read(googleCalendarSyncServiceProvider).synchronize(
        uid: user.uid,
        targetMode: targetMode,
        interactiveAuth: true,
      ),
    );
    if (!ref.mounted) return null;
    state = result;
    ref.invalidate(calendarPermissionControllerProvider);
    return result.value;
  }

  Future<int> importCandidates(
    List<CalendarImportCandidate> candidates,
  ) async {
    final user = ref.read(currentUserProvider);
    if (user == null || candidates.isEmpty) return 0;

    final repo = ref.read(eventsRepositoryProvider);
    var count = 0;
    for (final candidate in candidates) {
      await repo.upsertEvent(
        user.uid,
        title: candidate.title,
        eventDate: candidate.eventDate,
        hasYear: true,
        type: candidate.suggestedType,
        isRecurringAnnual: candidate.isRecurringAnnual,
        reminderOffsets: const [7, 1, 0],
        notes: candidate.notes,
        googleCalendarEventId: candidate.googleEventId,
        googleCalendarId: candidate.googleCalendarId,
        lastSyncedAt: DateTime.now(),
      );
      count++;
    }
    return count;
  }
}
