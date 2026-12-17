import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';

part 'calendar_sync_result.freezed.dart';

@freezed
abstract class CalendarImportCandidate with _$CalendarImportCandidate {
  const factory CalendarImportCandidate({
    required String googleEventId,
    required String googleCalendarId,
    required String title,
    required DateTime eventDate,
    required bool isRecurringAnnual,
    required EventType suggestedType,
    String? notes,
  }) = _CalendarImportCandidate;
}

@freezed
abstract class CalendarSyncResult with _$CalendarSyncResult {
  const factory CalendarSyncResult({
    required int pushedCount,
    required int updatedLocalCount,
    required String targetCalendarId,
    @Default(<CalendarImportCandidate>[])
    List<CalendarImportCandidate> importCandidates,
    String? note,
  }) = _CalendarSyncResult;
}
