import 'package:flutter_test/flutter_test.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';
import 'package:vdzu/features/events/domain/services/event_countdown_calculator.dart';

void main() {
  group('EventCountdownCalculator', () {
    test('computes upcoming annual birthday and milestone age', () {
      final birthday = TrackedEvent(
        id: 'e1',
        title: "Maya's Birthday",
        eventDate: DateTime(1998, 8, 20),
        hasYear: true,
        type: EventType.birthday,
        isRecurringAnnual: true,
        createdAt: DateTime(2026, 1, 1),
      );

      final before = EventCountdownCalculator.compute(
        birthday,
        referenceDate: DateTime(2026, 8, 10),
      );
      expect(before.nextOccurrence, DateTime(2026, 8, 20));
      expect(before.daysRemaining, 10);
      expect(before.upcomingMilestoneNumber, 28);
      expect(before.milestoneLabel, 'Turns 28');

      final after = EventCountdownCalculator.compute(
        birthday,
        referenceDate: DateTime(2026, 8, 25),
      );
      expect(after.nextOccurrence, DateTime(2027, 8, 20));
      expect(after.upcomingMilestoneNumber, 29);
      expect(after.milestoneLabel, 'Turns 29');
    });

    test('handles Feb 29 leap-year birthdays on non-leap years', () {
      final leapBirthday = TrackedEvent(
        id: 'e2',
        title: 'Leap Birthday',
        eventDate: DateTime(2000, 2, 29),
        hasYear: true,
        type: EventType.birthday,
        isRecurringAnnual: true,
        createdAt: DateTime(2026, 1, 1),
      );

      final result = EventCountdownCalculator.compute(
        leapBirthday,
        referenceDate: DateTime(2026, 2, 20),
      );
      expect(result.nextOccurrence, DateTime(2026, 2, 28));
      expect(result.daysRemaining, 8);
      expect(result.milestoneLabel, 'Turns 26');
    });

    test('omits milestone when hasYear is false and handles elapsed one-time events', () {
      final anniversaryNoYear = TrackedEvent(
        id: 'e3',
        title: 'Anniversary',
        eventDate: DateTime(2026, 6, 15),
        hasYear: false,
        type: EventType.anniversary,
        isRecurringAnnual: true,
        createdAt: DateTime(2026, 1, 1),
      );

      final res = EventCountdownCalculator.compute(
        anniversaryNoYear,
        referenceDate: DateTime(2026, 6, 15),
      );
      expect(res.isToday, isTrue);
      expect(res.milestoneLabel, isNull);

      final oneTimePast = TrackedEvent(
        id: 'e4',
        title: 'Launch Day',
        eventDate: DateTime(2026, 3, 1),
        hasYear: true,
        type: EventType.custom,
        isRecurringAnnual: false,
        createdAt: DateTime(2026, 1, 1),
      );

      final pastRes = EventCountdownCalculator.compute(
        oneTimePast,
        referenceDate: DateTime(2026, 3, 10),
      );
      expect(pastRes.isElapsed, isTrue);
      expect(pastRes.daysRemaining, -9);
    });

    test('sorts soonest active events before elapsed events', () {
      final events = [
        TrackedEvent(
          id: 'past',
          title: 'Past Event',
          eventDate: DateTime(2026, 1, 1),
          isRecurringAnnual: false,
          createdAt: DateTime(2026, 1, 1),
        ),
        TrackedEvent(
          id: 'later',
          title: 'Later Birthday',
          eventDate: DateTime(1995, 12, 25),
          isRecurringAnnual: true,
          createdAt: DateTime(2026, 1, 1),
        ),
        TrackedEvent(
          id: 'soon',
          title: 'Soon Anniversary',
          eventDate: DateTime(2021, 5, 5),
          type: EventType.anniversary,
          isRecurringAnnual: true,
          createdAt: DateTime(2026, 1, 1),
        ),
      ];

      final sorted = EventCountdownCalculator.sortBySoonest(
        events,
        referenceDate: DateTime(2026, 5, 1),
      );
      expect(sorted.map((c) => c.event.id).toList(), ['soon', 'later', 'past']);
    });
  });
}
