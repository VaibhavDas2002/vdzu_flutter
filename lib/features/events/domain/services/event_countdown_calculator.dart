import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';

/// Computed live countdown and milestone metadata for a [TrackedEvent].
class EventCountdown {
  const EventCountdown({
    required this.event,
    required this.nextOccurrence,
    required this.daysRemaining,
    this.upcomingMilestoneNumber,
    this.milestoneLabel,
  });

  final TrackedEvent event;
  final DateTime nextOccurrence;
  final int daysRemaining;
  final int? upcomingMilestoneNumber;
  final String? milestoneLabel;

  bool get isElapsed => daysRemaining < 0;
  bool get isToday => daysRemaining == 0;
}

/// Pure Dart countdown & milestone engine for birthdays, anniversaries, and events.
abstract final class EventCountdownCalculator {
  static EventCountdown compute(
    TrackedEvent event, {
    DateTime? referenceDate,
  }) {
    final today = (referenceDate ?? DateTime.now()).dateOnly;
    final origin = event.eventDate.dateOnly;

    final DateTime nextOccurrence;
    if (!event.isRecurringAnnual) {
      nextOccurrence = origin;
    } else {
      final candidateThisYear = _safeAnnualDate(
        year: today.year,
        month: origin.month,
        day: origin.day,
      );
      nextOccurrence = candidateThisYear.isBefore(today)
          ? _safeAnnualDate(
              year: today.year + 1,
              month: origin.month,
              day: origin.day,
            )
          : candidateThisYear;
    }

    final daysRemaining = today.calendarDaysTo(nextOccurrence);

    int? milestoneNumber;
    String? milestoneLabel;
    if (event.hasYear) {
      final diffYears = nextOccurrence.year - origin.year;
      if (diffYears > 0) {
        milestoneNumber = diffYears;
        milestoneLabel = switch (event.type) {
          EventType.birthday => 'Turns $diffYears',
          EventType.anniversary => '${_ordinal(diffYears)} Anniversary',
          EventType.custom => '$diffYears ${diffYears == 1 ? 'year' : 'years'}',
        };
      }
    }

    return EventCountdown(
      event: event,
      nextOccurrence: nextOccurrence,
      daysRemaining: daysRemaining,
      upcomingMilestoneNumber: milestoneNumber,
      milestoneLabel: milestoneLabel,
    );
  }

  static List<EventCountdown> sortBySoonest(
    List<TrackedEvent> events, {
    DateTime? referenceDate,
  }) {
    final computed = events
        .map((e) => compute(e, referenceDate: referenceDate))
        .toList();

    computed.sort((a, b) {
      if (a.isElapsed != b.isElapsed) {
        return a.isElapsed ? 1 : -1;
      }
      if (a.isElapsed && b.isElapsed) {
        return b.daysRemaining.compareTo(a.daysRemaining);
      }
      final byDays = a.daysRemaining.compareTo(b.daysRemaining);
      if (byDays != 0) return byDays;
      return a.event.title.toLowerCase().compareTo(b.event.title.toLowerCase());
    });

    return computed;
  }

  static DateTime _safeAnnualDate({
    required int year,
    required int month,
    required int day,
  }) {
    // Handle Feb 29 leap-year birthdays cleanly in non-leap years as Feb 28.
    if (month == 2 && day == 29 && !_isLeapYear(year)) {
      return DateTime(year, 2, 28);
    }
    return DateTime(year, month, day);
  }

  static bool _isLeapYear(int year) {
    if (year % 400 == 0) return true;
    if (year % 100 == 0) return false;
    return year % 4 == 0;
  }

  static String _ordinal(int number) {
    final mod100 = number % 100;
    if (mod100 >= 11 && mod100 <= 13) return '${number}th';
    return switch (number % 10) {
      1 => '${number}st',
      2 => '${number}nd',
      3 => '${number}rd',
      _ => '${number}th',
    };
  }
}
