import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/theme/theme_provider.dart';

part 'settings_providers.g.dart';

/// Destination Google Calendar mode for pushing VDZU events.
enum CalendarTargetMode {
  dedicated,
  primary,
}

@Riverpod(keepAlive: true)
class CalendarTargetController extends _$CalendarTargetController {
  @override
  CalendarTargetMode build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final raw = prefs.getString(AppConstants.calendarTargetModePrefKey);
    return switch (raw) {
      'primary' => CalendarTargetMode.primary,
      _ => CalendarTargetMode.dedicated,
    };
  }

  Future<void> setMode(CalendarTargetMode mode) async {
    state = mode;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(AppConstants.calendarTargetModePrefKey, mode.name);
  }
}
