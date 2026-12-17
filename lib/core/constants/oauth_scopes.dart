import 'package:googleapis/calendar/v3.dart' as gcal;

/// OAuth 2.0 scopes requested by VDZU during Google Sign-In / authorization.
abstract final class OAuthScopes {
  /// Read/write access to Google Calendar events.
  static const String calendarEvents = gcal.CalendarApi.calendarEventsScope;

  /// Allows creating & managing the dedicated VDZU secondary calendar cleanly.
  static const String calendarAppCreated =
      gcal.CalendarApi.calendarAppCreatedScope;

  static const List<String> calendarScopes = [
    calendarEvents,
    calendarAppCreated,
  ];

  static const List<String> calendarEventOnlyScopes = [
    calendarEvents,
  ];
}
