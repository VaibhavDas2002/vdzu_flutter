import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/utils/json_converters.dart';

part 'tracked_event.freezed.dart';
part 'tracked_event.g.dart';

enum EventType {
  @JsonValue('birthday')
  birthday('Birthday'),
  @JsonValue('anniversary')
  anniversary('Anniversary'),
  @JsonValue('custom')
  custom('Event');

  const EventType(this.label);

  final String label;
}

@freezed
abstract class TrackedEvent with _$TrackedEvent {
  const factory TrackedEvent({
    required String id,
    required String title,
    String? personName,
    @TimestampConverter() required DateTime eventDate,
    @Default(true) bool hasYear,
    @Default(EventType.birthday) EventType type,
    @Default(true) bool isRecurringAnnual,
    @Default(AppConstants.defaultEventReminderOffsets) List<int> reminderOffsets,
    String? notes,
    String? googleCalendarEventId,
    String? googleCalendarId,
    @NullableTimestampConverter() DateTime? lastSyncedAt,
    @TimestampConverter() required DateTime createdAt,
  }) = _TrackedEvent;

  factory TrackedEvent.fromJson(Map<String, dynamic> json) =>
      _$TrackedEventFromJson(json);
}
