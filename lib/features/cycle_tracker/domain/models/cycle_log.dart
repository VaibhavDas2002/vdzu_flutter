import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vdzu/core/utils/json_converters.dart';

part 'cycle_log.freezed.dart';
part 'cycle_log.g.dart';

enum FlowIntensity {
  @JsonValue('light')
  light('Light'),
  @JsonValue('medium')
  medium('Medium'),
  @JsonValue('heavy')
  heavy('Heavy');

  const FlowIntensity(this.label);

  final String label;
}

@freezed
abstract class CycleLog with _$CycleLog {
  const factory CycleLog({
    required String id,
    @TimestampConverter() required DateTime startDate,
    @NullableTimestampConverter() DateTime? endDate,
    @Default(FlowIntensity.medium) FlowIntensity flowIntensity,
    @Default(<String>[]) List<String> symptoms,
    @Default('Calm') String mood,
    String? notes,
    @TimestampConverter() required DateTime createdAt,
  }) = _CycleLog;

  factory CycleLog.fromJson(Map<String, dynamic> json) =>
      _$CycleLogFromJson(json);
}
