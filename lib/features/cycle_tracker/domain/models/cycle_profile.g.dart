// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cycle_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CycleProfile _$CycleProfileFromJson(Map<String, dynamic> json) =>
    _CycleProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      relationshipLabel: json['relationshipLabel'] as String? ?? 'Self',
      avatarKey: json['avatarKey'] as String? ?? 'person',
      colorValue: (json['colorValue'] as num?)?.toInt() ?? 0xFFE11D48,
      averageCycleLength:
          (json['averageCycleLength'] as num?)?.toInt() ??
          AppConstants.defaultCycleLengthDays,
      averagePeriodLength:
          (json['averagePeriodLength'] as num?)?.toInt() ??
          AppConstants.defaultPeriodLengthDays,
      remindersEnabled: json['remindersEnabled'] as bool? ?? true,
      reminderDaysBefore:
          (json['reminderDaysBefore'] as num?)?.toInt() ??
          AppConstants.defaultCycleReminderDaysBefore,
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$CycleProfileToJson(_CycleProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'relationshipLabel': instance.relationshipLabel,
      'avatarKey': instance.avatarKey,
      'colorValue': instance.colorValue,
      'averageCycleLength': instance.averageCycleLength,
      'averagePeriodLength': instance.averagePeriodLength,
      'remindersEnabled': instance.remindersEnabled,
      'reminderDaysBefore': instance.reminderDaysBefore,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };
