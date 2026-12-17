import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/utils/json_converters.dart';

part 'cycle_profile.freezed.dart';
part 'cycle_profile.g.dart';

@freezed
abstract class CycleProfile with _$CycleProfile {
  const factory CycleProfile({
    required String id,
    required String name,
    @Default('Self') String relationshipLabel,
    @Default('person') String avatarKey,
    @Default(0xFFE11D48) int colorValue,
    @Default(AppConstants.defaultCycleLengthDays) int averageCycleLength,
    @Default(AppConstants.defaultPeriodLengthDays) int averagePeriodLength,
    @Default(true) bool remindersEnabled,
    @Default(AppConstants.defaultCycleReminderDaysBefore) int reminderDaysBefore,
    @TimestampConverter() required DateTime createdAt,
  }) = _CycleProfile;

  factory CycleProfile.fromJson(Map<String, dynamic> json) =>
      _$CycleProfileFromJson(json);
}
