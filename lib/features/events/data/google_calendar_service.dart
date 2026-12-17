import 'package:googleapis/calendar/v3.dart' as gcal;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/errors/app_exception.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/features/auth/data/auth_repository.dart';
import 'package:vdzu/features/events/data/events_repository.dart';
import 'package:vdzu/features/events/domain/models/calendar_sync_result.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';
import 'package:vdzu/features/settings/presentation/providers/settings_providers.dart';

/// Abstraction over Google Calendar v3 API calls for clean unit testing.
abstract interface class GoogleCalendarApiGateway {
  Future<String> resolveTargetCalendarId({
    required CalendarTargetMode mode,
    required bool canManageDedicatedCalendar,
  });

  Future<gcal.Event> insertEvent(String calendarId, gcal.Event event);
  Future<gcal.Event> patchEvent(
    String calendarId,
    String eventId,
    gcal.Event event,
  );
  Future<List<gcal.Event>> listUpcomingEvents(
    String calendarId, {
    required DateTime timeMin,
  });
}

/// Live `googleapis` Calendar v3 implementation.
class LiveGoogleCalendarApiGateway implements GoogleCalendarApiGateway {
  LiveGoogleCalendarApiGateway(this._api, this._prefs);

  final gcal.CalendarApi _api;
  final SharedPreferences _prefs;

  @override
  Future<String> resolveTargetCalendarId({
    required CalendarTargetMode mode,
    required bool canManageDedicatedCalendar,
  }) async {
    if (mode == CalendarTargetMode.primary || !canManageDedicatedCalendar) {
      return AppConstants.primaryCalendarId;
    }

    final cachedId = _prefs.getString(AppConstants.dedicatedCalendarIdPrefKey);
    if (cachedId != null && cachedId.isNotEmpty) {
      try {
        await _api.calendars.get(cachedId);
        return cachedId;
      } on gcal.DetailedApiRequestError catch (e) {
        if (e.status != 404 && e.status != 410) {
          return AppConstants.primaryCalendarId;
        }
      }
    }

    // Look for an existing VDZU Events calendar before creating a new one.
    try {
      final list = await _api.calendarList.list();
      for (final entry in list.items ?? const <gcal.CalendarListEntry>[]) {
        if (entry.summary == AppConstants.dedicatedCalendarName &&
            entry.id != null) {
          await _prefs.setString(
            AppConstants.dedicatedCalendarIdPrefKey,
            entry.id!,
          );
          return entry.id!;
        }
      }

      final created = await _api.calendars.insert(
        gcal.Calendar(
          summary: AppConstants.dedicatedCalendarName,
          description: 'Birthdays, anniversaries, and milestones synced by VDZU',
        ),
      );
      if (created.id != null && created.id!.isNotEmpty) {
        await _prefs.setString(
          AppConstants.dedicatedCalendarIdPrefKey,
          created.id!,
        );
        return created.id!;
      }
    } catch (_) {
      // Fall back safely to primary if calendar creation scope wasn't granted.
    }

    return AppConstants.primaryCalendarId;
  }

  @override
  Future<gcal.Event> insertEvent(String calendarId, gcal.Event event) {
    return _api.events.insert(event, calendarId);
  }

  @override
  Future<gcal.Event> patchEvent(
    String calendarId,
    String eventId,
    gcal.Event event,
  ) {
    return _api.events.patch(event, calendarId, eventId);
  }

  @override
  Future<List<gcal.Event>> listUpcomingEvents(
    String calendarId, {
    required DateTime timeMin,
  }) async {
    final response = await _api.events.list(
      calendarId,
      timeMin: timeMin.toUtc(),
      maxResults: 100,
      singleEvents: false,
      showDeleted: false,
    );
    return response.items ?? const <gcal.Event>[];
  }
}

/// Coordinates duplicate-free two-way sync between Firestore events and Google Calendar.
class GoogleCalendarSyncService {
  GoogleCalendarSyncService({
    required AuthRepository authRepository,
    required EventsRepository eventsRepository,
    required SharedPreferences prefs,
    GoogleCalendarApiGateway Function(gcal.CalendarApi api)? gatewayFactory,
  }) : this._(
         authRepository: authRepository,
         eventsRepository: eventsRepository,
         prefs: prefs,
         gatewayFactory: gatewayFactory,
       );

  const GoogleCalendarSyncService._({
    required this._authRepository,
    required this._eventsRepository,
    required this._prefs,
    this._gatewayFactory,
  });

  final AuthRepository _authRepository;
  final EventsRepository _eventsRepository;
  final SharedPreferences _prefs;
  final GoogleCalendarApiGateway Function(gcal.CalendarApi api)?
  _gatewayFactory;

  /// Pushes all local events to Google Calendar and pulls/matches remote events.
  Future<CalendarSyncResult> synchronize({
    required String uid,
    required CalendarTargetMode targetMode,
    bool interactiveAuth = true,
    DateTime? now,
  }) async {
    final session = await _authRepository.acquireCalendarClient(
      interactive: interactiveAuth,
    );

    try {
      final api = gcal.CalendarApi(session.client);
      final gateway = _gatewayFactory != null
          ? _gatewayFactory(api)
          : LiveGoogleCalendarApiGateway(api, _prefs);

      return await synchronizeWithGateway(
        uid: uid,
        gateway: gateway,
        targetMode: targetMode,
        canManageDedicatedCalendar: session.canManageDedicatedCalendar,
        now: now,
      );
    } on AppException {
      rethrow;
    } on gcal.DetailedApiRequestError catch (error) {
      if (error.status == 401 || error.status == 403) {
        throw CalendarPermissionException(
          'Google Calendar access expired or was denied (${error.message ?? error.status}). Please re-sync in Settings.',
          error,
        );
      }
      throw CalendarSyncException(
        'Google Calendar API error (${error.status}): ${error.message ?? 'Unknown error'}',
        error,
      );
    } catch (error) {
      throw CalendarSyncException('Failed to sync with Google Calendar.', error);
    } finally {
      session.client.close();
    }
  }

  /// Pure sync algorithm testable directly against a mocked [GoogleCalendarApiGateway].
  Future<CalendarSyncResult> synchronizeWithGateway({
    required String uid,
    required GoogleCalendarApiGateway gateway,
    required CalendarTargetMode targetMode,
    required bool canManageDedicatedCalendar,
    DateTime? now,
  }) async {
    final referenceNow = (now ?? DateTime.now()).dateOnly;
    final targetCalendarId = await gateway.resolveTargetCalendarId(
      mode: targetMode,
      canManageDedicatedCalendar: canManageDedicatedCalendar,
    );

    final localEvents = await _eventsRepository.fetchEvents(uid);
    var pushedCount = 0;

    for (final local in localEvents) {
      final payload = _toGoogleEvent(local);
      final existingGoogleId = local.googleCalendarEventId;
      final destCalendarId = local.googleCalendarId ?? targetCalendarId;

      if (existingGoogleId == null || existingGoogleId.isEmpty) {
        final inserted = await gateway.insertEvent(targetCalendarId, payload);
        if (inserted.id != null && inserted.id!.isNotEmpty) {
          await _eventsRepository.markSynced(
            uid,
            local,
            googleCalendarEventId: inserted.id!,
            googleCalendarId: targetCalendarId,
          );
          pushedCount++;
        }
      } else {
        try {
          await gateway.patchEvent(destCalendarId, existingGoogleId, payload);
          await _eventsRepository.markSynced(
            uid,
            local,
            googleCalendarEventId: existingGoogleId,
            googleCalendarId: destCalendarId,
          );
          pushedCount++;
        } on gcal.DetailedApiRequestError catch (e) {
          if (e.status == 404 || e.status == 410) {
            final recreated = await gateway.insertEvent(
              targetCalendarId,
              payload,
            );
            if (recreated.id != null && recreated.id!.isNotEmpty) {
              await _eventsRepository.markSynced(
                uid,
                local,
                googleCalendarEventId: recreated.id!,
                googleCalendarId: targetCalendarId,
              );
              pushedCount++;
            }
          } else {
            rethrow;
          }
        }
      }
    }

    // Refresh local snapshot after push to match linked googleCalendarEventId values.
    final refreshedEvents = await _eventsRepository.fetchEvents(uid);
    final byGoogleId = <String, TrackedEvent>{
      for (final e in refreshedEvents)
        if (e.googleCalendarEventId != null &&
            e.googleCalendarEventId!.isNotEmpty)
          e.googleCalendarEventId!: e,
    };

    final calendarsToPull = <String>{
      AppConstants.primaryCalendarId,
      targetCalendarId,
    };

    var updatedLocalCount = 0;
    final importCandidates = <CalendarImportCandidate>[];
    final seenRemoteIds = <String>{};

    for (final calendarId in calendarsToPull) {
      final remoteItems = await gateway.listUpcomingEvents(
        calendarId,
        timeMin: referenceNow.addCalendarDays(-1),
      );

      for (final remote in remoteItems) {
        final remoteId = remote.id;
        if (remoteId == null ||
            remoteId.isEmpty ||
            remote.status == 'cancelled' ||
            !seenRemoteIds.add(remoteId)) {
          continue;
        }

        final remoteSummary = remote.summary?.trim() ?? '';
        final remoteDate = _extractEventDate(remote);
        if (remoteSummary.isEmpty || remoteDate == null) continue;

        final matchedLocal = byGoogleId[remoteId];
        if (matchedLocal != null) {
          // Update local title/notes if modified remotely without duplicating.
          if (matchedLocal.title != remoteSummary ||
              !matchedLocal.eventDate.isSameCalendarDay(remoteDate)) {
            await _eventsRepository.upsertEvent(
              uid,
              existingId: matchedLocal.id,
              title: remoteSummary,
              personName: matchedLocal.personName,
              eventDate: remoteDate,
              hasYear: matchedLocal.hasYear,
              type: matchedLocal.type,
              isRecurringAnnual: matchedLocal.isRecurringAnnual,
              reminderOffsets: matchedLocal.reminderOffsets,
              notes: remote.description ?? matchedLocal.notes,
              googleCalendarEventId: remoteId,
              googleCalendarId: calendarId,
              lastSyncedAt: DateTime.now(),
              createdAt: matchedLocal.createdAt,
            );
            updatedLocalCount++;
          }
        } else {
          importCandidates.add(
            CalendarImportCandidate(
              googleEventId: remoteId,
              googleCalendarId: calendarId,
              title: remoteSummary,
              eventDate: remoteDate,
              isRecurringAnnual: _isYearlyRecurrence(remote),
              suggestedType: _inferEventType(remote),
              notes: remote.description,
            ),
          );
        }
      }
    }

    String? note;
    if (targetMode == CalendarTargetMode.dedicated &&
        targetCalendarId == AppConstants.primaryCalendarId) {
      note =
          'Synced to Primary calendar (dedicated "${AppConstants.dedicatedCalendarName}" calendar was not authorized).';
    }

    return CalendarSyncResult(
      pushedCount: pushedCount,
      updatedLocalCount: updatedLocalCount,
      targetCalendarId: targetCalendarId,
      importCandidates: importCandidates,
      note: note,
    );
  }

  gcal.Event _toGoogleEvent(TrackedEvent event) {
    final startUtc = DateTime.utc(
      event.eventDate.year,
      event.eventDate.month,
      event.eventDate.day,
    );
    final endUtc = startUtc.add(const Duration(days: 1));

    final descriptionBuffer = StringBuffer();
    if (event.personName != null && event.personName!.isNotEmpty) {
      descriptionBuffer.writeln('Person: ${event.personName}');
    }
    descriptionBuffer.writeln('Category: ${event.type.label}');
    if (event.notes != null && event.notes!.isNotEmpty) {
      descriptionBuffer.writeln(event.notes);
    }

    return gcal.Event(
      summary: event.title,
      description: descriptionBuffer.toString().trim(),
      start: gcal.EventDateTime(date: startUtc),
      end: gcal.EventDateTime(date: endUtc),
      recurrence: event.isRecurringAnnual ? const ['RRULE:FREQ=YEARLY'] : null,
      extendedProperties: gcal.EventExtendedProperties(
        private: {
          'vdzuEventId': event.id,
          'vdzuType': event.type.name,
        },
      ),
    );
  }

  DateTime? _extractEventDate(gcal.Event remote) {
    final raw = remote.start?.date ?? remote.start?.dateTime?.toLocal();
    return raw?.dateOnly;
  }

  bool _isYearlyRecurrence(gcal.Event remote) {
    if (remote.eventType == 'birthday') return true;
    final rules = remote.recurrence ?? const <String>[];
    return rules.any((r) => r.toUpperCase().contains('FREQ=YEARLY'));
  }

  EventType _inferEventType(gcal.Event remote) {
    if (remote.eventType == 'birthday') return EventType.birthday;
    final text = '${remote.summary ?? ''} ${remote.description ?? ''}'
        .toLowerCase();
    if (text.contains('birthday') || text.contains('bday')) {
      return EventType.birthday;
    }
    if (text.contains('anniversary')) {
      return EventType.anniversary;
    }
    return EventType.custom;
  }
}
