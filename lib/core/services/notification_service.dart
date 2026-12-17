import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import 'package:vdzu/core/constants/app_constants.dart';

part 'notification_service.g.dart';

/// Handles timezone initialization and local scheduled reminders for VDZU.
class NotificationService {
  NotificationService(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();
    try {
      final tzInfo = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(tzInfo.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
      macOS: darwinSettings,
    );

    await _plugin.initialize(settings: initSettings);
    _initialized = true;
  }

  Future<bool> requestPermissions() async {
    if (kIsWeb) return false;
    await initialize();

    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      final granted = await android.requestNotificationsPermission();
      return granted ?? false;
    }
    return true;
  }

  Future<void> scheduleCycleReminder({
    required String profileId,
    required String profileName,
    required DateTime scheduledDate,
    required int daysBefore,
  }) async {
    await _scheduleAtMorning(
      id: deterministicId('cycle:$profileId'),
      title: 'Cycle reminder • $profileName',
      body: daysBefore == 0
          ? 'Predicted period starts today.'
          : 'Predicted period starts in $daysBefore ${daysBefore == 1 ? 'day' : 'days'}.',
      targetDate: scheduledDate,
      channelId: AppConstants.cycleNotificationChannelId,
      channelName: AppConstants.cycleNotificationChannelName,
      channelDescription: AppConstants.cycleNotificationChannelDescription,
      payload: 'cycle:$profileId',
    );
  }

  Future<void> cancelCycleReminder(String profileId) async {
    await initialize();
    await _plugin.cancel(id: deterministicId('cycle:$profileId'));
  }

  Future<void> scheduleEventReminder({
    required String eventId,
    required String title,
    required DateTime reminderDate,
    required int offsetDays,
  }) async {
    final timingLabel = switch (offsetDays) {
      0 => 'Today',
      1 => 'Tomorrow',
      _ => 'In $offsetDays days',
    };

    await _scheduleAtMorning(
      id: deterministicId('event:$eventId:$offsetDays'),
      title: '$title • $timingLabel',
      body: offsetDays == 0
          ? 'Happening today!'
          : 'Upcoming event reminder ($timingLabel).',
      targetDate: reminderDate,
      channelId: AppConstants.eventNotificationChannelId,
      channelName: AppConstants.eventNotificationChannelName,
      channelDescription: AppConstants.eventNotificationChannelDescription,
      payload: 'event:$eventId',
    );
  }

  Future<void> cancelEventReminders(String eventId, List<int> offsets) async {
    await initialize();
    for (final offset in offsets) {
      await _plugin.cancel(id: deterministicId('event:$eventId:$offset'));
    }
  }

  Future<void> cancelAll() async {
    await initialize();
    await _plugin.cancelAll();
  }

  Future<void> _scheduleAtMorning({
    required int id,
    required String title,
    required String body,
    required DateTime targetDate,
    required String channelId,
    required String channelName,
    required String channelDescription,
    required String payload,
  }) async {
    await initialize();

    final scheduled = tz.TZDateTime(
      tz.local,
      targetDate.year,
      targetDate.month,
      targetDate.day,
      9,
      0,
    );

    if (!scheduled.isAfter(tz.TZDateTime.now(tz.local))) {
      await _plugin.cancel(id: id);
      return;
    }

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: channelDescription,
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(),
    );

    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduled,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: payload,
    );
  }

  /// Stable positive 31-bit notification ID from a logical key.
  static int deterministicId(String key) {
    var hash = 0x811c9dc5;
    for (final unit in key.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return hash == 0 ? 1 : hash;
  }
}

@Riverpod(keepAlive: true)
NotificationService notificationService(Ref ref) {
  return NotificationService(FlutterLocalNotificationsPlugin());
}
