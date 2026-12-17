import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/core/services/firestore_service.dart';
import 'package:vdzu/core/services/notification_service.dart';
import 'package:vdzu/core/theme/theme_provider.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/cycle_tracker/data/cycle_repository.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_log.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_prediction.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';
import 'package:vdzu/features/cycle_tracker/domain/services/cycle_prediction_engine.dart';

part 'cycle_providers.g.dart';

@Riverpod(keepAlive: true)
CycleDataSource cycleDataSource(Ref ref) {
  return FirestoreCycleDataSource(ref.watch(firebaseFirestoreProvider));
}

@Riverpod(keepAlive: true)
CycleRepository cycleRepository(Ref ref) {
  return CycleRepository(ref.watch(cycleDataSourceProvider));
}

@riverpod
Stream<List<CycleProfile>> cycleProfiles(Ref ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return Stream.value(const []);
  return ref.watch(cycleRepositoryProvider).watchProfiles(user.uid);
}

@Riverpod(keepAlive: true)
class ActiveCycleProfileIdController extends _$ActiveCycleProfileIdController {
  @override
  String? build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return prefs.getString(AppConstants.activeCycleProfilePrefKey);
  }

  Future<void> selectProfile(String profileId) async {
    state = profileId;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(AppConstants.activeCycleProfilePrefKey, profileId);
  }
}

@riverpod
CycleProfile? activeCycleProfile(Ref ref) {
  final profiles = ref.watch(cycleProfilesProvider).value ?? const [];
  if (profiles.isEmpty) return null;

  final selectedId = ref.watch(activeCycleProfileIdControllerProvider);
  if (selectedId != null) {
    for (final profile in profiles) {
      if (profile.id == selectedId) return profile;
    }
  }
  return profiles.first;
}

@riverpod
Stream<List<CycleLog>> cycleLogsForProfile(Ref ref, String profileId) {
  final user = ref.watch(currentUserProvider);
  if (user == null || profileId.isEmpty) return Stream.value(const []);
  return ref.watch(cycleRepositoryProvider).watchLogs(user.uid, profileId);
}

@riverpod
AsyncValue<CyclePrediction?> activeCyclePrediction(Ref ref) {
  final profile = ref.watch(activeCycleProfileProvider);
  if (profile == null) return const AsyncData(null);

  final logsAsync = ref.watch(cycleLogsForProfileProvider(profile.id));
  return logsAsync.whenData((logs) {
    final prediction = CyclePredictionEngine.predict(
      profile: profile,
      logs: logs,
    );
    unawaited(_syncProfileReminder(ref, profile, prediction));
    return prediction;
  });
}

Future<void> _syncProfileReminder(
  Ref ref,
  CycleProfile profile,
  CyclePrediction prediction,
) async {
  final notifications = ref.read(notificationServiceProvider);
  if (!profile.remindersEnabled || prediction.nextPeriodStartDate == null) {
    await notifications.cancelCycleReminder(profile.id);
    return;
  }

  final reminderDate = prediction.nextPeriodStartDate!.addCalendarDays(
    -profile.reminderDaysBefore,
  );
  await notifications.scheduleCycleReminder(
    profileId: profile.id,
    profileName: profile.name,
    scheduledDate: reminderDate,
    daysBefore: profile.reminderDaysBefore,
  );
}
