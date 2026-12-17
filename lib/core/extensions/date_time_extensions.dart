/// Calendar-date helpers that stay immune to Daylight Saving Time shifts.
extension DateTimeCalendarX on DateTime {
  /// Returns a local [DateTime] normalized to midnight (`00:00:00.000`).
  DateTime get dateOnly => DateTime(year, month, day);

  /// Returns a UTC midnight [DateTime] with the same calendar Y/M/D.
  DateTime get utcDateOnly => DateTime.utc(year, month, day);

  /// Adds [days] safely across DST transitions while preserving local Y/M/D.
  DateTime addCalendarDays(int days) {
    final shifted = utcDateOnly.add(Duration(days: days));
    return DateTime(shifted.year, shifted.month, shifted.day);
  }

  /// Exact whole-calendar-day difference (`other - this`) immune to DST hours.
  int calendarDaysTo(DateTime other) {
    return other.utcDateOnly.difference(utcDateOnly).inDays;
  }

  bool isSameCalendarDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}
