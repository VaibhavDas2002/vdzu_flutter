// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cycle_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CycleLog _$CycleLogFromJson(Map<String, dynamic> json) => _CycleLog(
  id: json['id'] as String,
  startDate: const TimestampConverter().fromJson(json['startDate']),
  endDate: const NullableTimestampConverter().fromJson(json['endDate']),
  flowIntensity:
      $enumDecodeNullable(_$FlowIntensityEnumMap, json['flowIntensity']) ??
      FlowIntensity.medium,
  symptoms:
      (json['symptoms'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  mood: json['mood'] as String? ?? 'Calm',
  notes: json['notes'] as String?,
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
);

Map<String, dynamic> _$CycleLogToJson(_CycleLog instance) => <String, dynamic>{
  'id': instance.id,
  'startDate': const TimestampConverter().toJson(instance.startDate),
  'endDate': const NullableTimestampConverter().toJson(instance.endDate),
  'flowIntensity': _$FlowIntensityEnumMap[instance.flowIntensity]!,
  'symptoms': instance.symptoms,
  'mood': instance.mood,
  'notes': instance.notes,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
};

const _$FlowIntensityEnumMap = {
  FlowIntensity.light: 'light',
  FlowIntensity.medium: 'medium',
  FlowIntensity.heavy: 'heavy',
};
