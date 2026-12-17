/// Central application constants, defaults, and notification identifiers.
abstract final class AppConstants {
  static const String appName = 'VDZU';
  static const String appTagline = 'Personal Utility Hub';
  static const String logoAssetPath = 'assets/images/android-chrome-512x512.png';
  static const String logoSmallAssetPath =
      'assets/images/android-chrome-192x192.png';

  // Wishlist defaults
  static const String defaultCurrency = 'INR';
  static const List<String> supportedCurrencies = [
    'INR',
    'USD',
    'EUR',
    'GBP',
    'JPY',
    'CAD',
    'AUD',
  ];

  static const List<String> wishlistCategories = [
    'Electronics',
    'Fashion',
    'Home & Living',
    'Books',
    'Gifts',
    'Health & Wellness',
    'Travel',
    'Other',
  ];

  // Cycle tracker defaults
  static const int defaultCycleLengthDays = 28;
  static const int defaultPeriodLengthDays = 5;
  static const int minCycleLengthDays = 15;
  static const int maxCycleLengthDays = 60;
  static const int minPeriodLengthDays = 1;
  static const int maxPeriodLengthDays = 14;
  static const int defaultCycleReminderDaysBefore = 2;

  static const List<String> commonCycleSymptoms = [
    'Cramps',
    'Fatigue',
    'Headache',
    'Bloating',
    'Mood Swings',
    'Backache',
    'Tender Breasts',
    'Cravings',
    'Acne',
    'Insomnia',
  ];

  static const List<String> commonCycleMoods = [
    'Calm',
    'Happy',
    'Energetic',
    'Tired',
    'Irritable',
    'Anxious',
    'Sensitive',
  ];

  // Events & Google Calendar defaults
  static const String dedicatedCalendarName = 'VDZU Events';
  static const String primaryCalendarId = 'primary';
  static const List<int> defaultEventReminderOffsets = [7, 1, 0];

  // SharedPreferences keys
  static const String themeModePrefKey = 'vdzu_theme_mode';
  static const String activeCycleProfilePrefKey = 'vdzu_active_cycle_profile_id';
  static const String calendarTargetModePrefKey = 'vdzu_calendar_target_mode';
  static const String dedicatedCalendarIdPrefKey = 'vdzu_dedicated_calendar_id';

  // Notification channels
  static const String cycleNotificationChannelId = 'vdzu_cycle_reminders';
  static const String cycleNotificationChannelName = 'Cycle Reminders';
  static const String cycleNotificationChannelDescription =
      'Upcoming period and cycle prediction reminders';

  static const String eventNotificationChannelId = 'vdzu_event_reminders';
  static const String eventNotificationChannelName = 'Birthday & Event Reminders';
  static const String eventNotificationChannelDescription =
      'Upcoming birthday, anniversary, and event reminders';
}
