import 'package:flutter_test/flutter_test.dart';
import 'package:googleapis/calendar/v3.dart' as gcal;
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vdzu/features/auth/data/auth_repository.dart';
import 'package:vdzu/features/events/data/events_repository.dart';
import 'package:vdzu/features/events/data/google_calendar_service.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';
import 'package:vdzu/features/settings/presentation/providers/settings_providers.dart';

class _MockEventsDataSource extends Mock implements EventsDataSource {}

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockCalendarGateway extends Mock implements GoogleCalendarApiGateway {}

void main() {
  late _MockEventsDataSource dataSource;
  late EventsRepository eventsRepository;
  late _MockAuthRepository authRepository;
  late _MockCalendarGateway gateway;
  late SharedPreferences prefs;
  late GoogleCalendarSyncService syncService;

  setUpAll(() {
    registerFallbackValue(
      TrackedEvent(
        id: 'fallback-event',
        title: 'Fallback',
        eventDate: DateTime(2026, 1, 1),
        createdAt: DateTime(2026, 1, 1),
      ),
    );
    registerFallbackValue(gcal.Event());
    registerFallbackValue(CalendarTargetMode.dedicated);
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    dataSource = _MockEventsDataSource();
    eventsRepository = EventsRepository(dataSource);
    authRepository = _MockAuthRepository();
    gateway = _MockCalendarGateway();
    syncService = GoogleCalendarSyncService(
      authRepository: authRepository,
      eventsRepository: eventsRepository,
      prefs: prefs,
    );
  });

  group('GoogleCalendarSyncService', () {
    test('pushes new events, patches existing ones without duplicating, and returns unlinked import candidates', () async {
      final unlinkedLocal = TrackedEvent(
        id: 'loc-1',
        title: "Alex's Birthday",
        eventDate: DateTime(1996, 7, 10),
        hasYear: true,
        type: EventType.birthday,
        isRecurringAnnual: true,
        createdAt: DateTime(2026, 1, 1),
      );
      final linkedLocal = TrackedEvent(
        id: 'loc-2',
        title: 'Wedding Anniversary',
        eventDate: DateTime(2022, 9, 12),
        hasYear: true,
        type: EventType.anniversary,
        isRecurringAnnual: true,
        googleCalendarEventId: 'gcal-existing-2',
        googleCalendarId: 'vdzu-cal-1',
        createdAt: DateTime(2026, 1, 1),
      );

      final savedEvents = <String, TrackedEvent>{
        'loc-1': unlinkedLocal,
        'loc-2': linkedLocal,
      };

      when(() => dataSource.fetchEvents('uid-1')).thenAnswer(
        (_) async => savedEvents.values.toList(),
      );
      when(() => dataSource.saveEvent('uid-1', any())).thenAnswer((inv) async {
        final event = inv.positionalArguments[1] as TrackedEvent;
        savedEvents[event.id] = event;
      });

      when(
        () => gateway.resolveTargetCalendarId(
          mode: CalendarTargetMode.dedicated,
          canManageDedicatedCalendar: true,
        ),
      ).thenAnswer((_) async => 'vdzu-cal-1');

      when(() => gateway.insertEvent('vdzu-cal-1', any())).thenAnswer(
        (_) async => gcal.Event(id: 'gcal-new-1'),
      );
      when(
        () => gateway.patchEvent('vdzu-cal-1', 'gcal-existing-2', any()),
      ).thenAnswer((_) async => gcal.Event(id: 'gcal-existing-2'));

      when(
        () => gateway.listUpcomingEvents(
          any(),
          timeMin: any(named: 'timeMin'),
        ),
      ).thenAnswer((inv) async {
        final calId = inv.positionalArguments.first as String;
        if (calId == 'vdzu-cal-1') {
          return [
            gcal.Event(
              id: 'gcal-new-1',
              summary: "Alex's Birthday",
              start: gcal.EventDateTime(date: DateTime(1996, 7, 10)),
            ),
            gcal.Event(
              id: 'gcal-existing-2',
              summary: 'Wedding Anniversary',
              start: gcal.EventDateTime(date: DateTime(2022, 9, 12)),
            ),
          ];
        }
        return [
          gcal.Event(
            id: 'gcal-remote-only-3',
            summary: "Sam's Birthday",
            eventType: 'birthday',
            start: gcal.EventDateTime(date: DateTime(2026, 11, 5)),
          ),
        ];
      });

      final result = await syncService.synchronizeWithGateway(
        uid: 'uid-1',
        gateway: gateway,
        targetMode: CalendarTargetMode.dedicated,
        canManageDedicatedCalendar: true,
        now: DateTime(2026, 5, 1),
      );

      expect(result.pushedCount, 2);
      expect(result.targetCalendarId, 'vdzu-cal-1');
      expect(savedEvents['loc-1']?.googleCalendarEventId, 'gcal-new-1');
      expect(result.importCandidates.length, 1);
      expect(result.importCandidates.first.googleEventId, 'gcal-remote-only-3');
      expect(result.importCandidates.first.suggestedType, EventType.birthday);

      verify(() => gateway.insertEvent('vdzu-cal-1', any())).called(1);
      verify(
        () => gateway.patchEvent('vdzu-cal-1', 'gcal-existing-2', any()),
      ).called(1);
    });
  });
}
