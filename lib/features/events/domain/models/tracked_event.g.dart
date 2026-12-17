// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracked_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrackedEvent _$TrackedEventFromJson(Map<String, dynamic> json) =>
    _TrackedEvent(
      id: json['id'] as String,
      title: json['title'] as String,
      personName: json['personName'] as String?,
      eventDate: const TimestampConverter().fromJson(json['eventDate']),
      hasYear: json['hasYear'] as bool? ?? true,
      type:
          $enumDecodeNullable(_$EventTypeEnumMap, json['type']) ??
          EventType.birthday,
      isRecurringAnnual: json['isRecurringAnnual'] as bool? ?? true,
      reminderOffsets:
          (json['reminderOffsets'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          AppConstants.defaultEventReminderOffsets,
      notes: json['notes'] as String?,
      googleCalendarEventId: json['googleCalendarEventId'] as String?,
      googleCalendarId: json['googleCalendarId'] as String?,
      lastSyncedAt: const NullableTimestampConverter().fromJson(
        json['lastSyncedAt'],
      ),
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$TrackedEventToJson(_TrackedEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'personName': instance.personName,
      'eventDate': const TimestampConverter().toJson(instance.eventDate),
      'hasYear': instance.hasYear,
      'type': _$EventTypeEnumMap[instance.type]!,
      'isRecurringAnnual': instance.isRecurringAnnual,
      'reminderOffsets': instance.reminderOffsets,
      'notes': instance.notes,
      'googleCalendarEventId': instance.googleCalendarEventId,
      'googleCalendarId': instance.googleCalendarId,
      'lastSyncedAt': const NullableTimestampConverter().toJson(
        instance.lastSyncedAt,
      ),
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };

const _$EventTypeEnumMap = {
  EventType.birthday: 'birthday',
  EventType.anniversary: 'anniversary',
  EventType.custom: 'custom',
};
