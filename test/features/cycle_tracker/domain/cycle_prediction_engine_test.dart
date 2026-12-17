import 'package:flutter_test/flutter_test.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_log.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_prediction.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';
import 'package:vdzu/features/cycle_tracker/domain/services/cycle_prediction_engine.dart';

void main() {
  final baseProfile = CycleProfile(
    id: 'p1',
    name: 'Self',
    averageCycleLength: 28,
    averagePeriodLength: 5,
    createdAt: DateTime(2026, 1, 1),
  );

  group('CyclePredictionEngine', () {
    test('returns noData state when profile has zero logs', () {
      final prediction = CyclePredictionEngine.predict(
        profile: baseProfile,
        logs: const [],
        referenceDate: DateTime(2026, 5, 10),
      );

      expect(prediction.currentPhase, CyclePhase.noData);
      expect(prediction.nextPeriodStartDate, isNull);
      expect(prediction.currentCycleDay, isNull);
      expect(prediction.effectiveCycleLength, 28);
      expect(prediction.effectivePeriodLength, 5);
    });

    test('computes next period, ovulation, fertile window, and menstrual phase from single log', () {
      final logs = [
        CycleLog(
          id: 'l1',
          startDate: DateTime(2026, 5, 1),
          endDate: DateTime(2026, 5, 5),
          createdAt: DateTime(2026, 5, 1),
        ),
      ];

      final prediction = CyclePredictionEngine.predict(
        profile: baseProfile,
        logs: logs,
        referenceDate: DateTime(2026, 5, 3),
      );

      expect(prediction.currentPhase, CyclePhase.menstrual);
      expect(prediction.currentCycleDay, 3);
      expect(prediction.nextPeriodStartDate, DateTime(2026, 5, 29));
      expect(prediction.nextPeriodEndDate, DateTime(2026, 6, 2));
      expect(prediction.daysUntilNextPeriod, 26);
      expect(prediction.estimatedOvulationDate, DateTime(2026, 5, 15));
      expect(prediction.fertileWindowStart, DateTime(2026, 5, 10));
      expect(prediction.fertileWindowEnd, DateTime(2026, 5, 16));
      expect(prediction.loggedPeriodDates.length, 5);
      expect(prediction.predictedPeriodDates.length, 5);
      expect(prediction.fertileDates.length, 7);
    });

    test('transitions cleanly across follicular, ovulation, and luteal phases', () {
      final logs = [
        CycleLog(
          id: 'l1',
          startDate: DateTime(2026, 5, 1),
          endDate: DateTime(2026, 5, 5),
          createdAt: DateTime(2026, 5, 1),
        ),
      ];

      final follicular = CyclePredictionEngine.predict(
        profile: baseProfile,
        logs: logs,
        referenceDate: DateTime(2026, 5, 9),
      );
      expect(follicular.currentPhase, CyclePhase.follicular);
      expect(follicular.currentCycleDay, 9);

      final ovulation = CyclePredictionEngine.predict(
        profile: baseProfile,
        logs: logs,
        referenceDate: DateTime(2026, 5, 15),
      );
      expect(ovulation.currentPhase, CyclePhase.ovulation);
      expect(ovulation.currentCycleDay, 15);

      final luteal = CyclePredictionEngine.predict(
        profile: baseProfile,
        logs: logs,
        referenceDate: DateTime(2026, 5, 24),
      );
      expect(luteal.currentPhase, CyclePhase.luteal);
      expect(luteal.daysUntilNextPeriod, 5);
    });

    test('adapts effective cycle length from multiple observed cycles', () {
      final logs = [
        CycleLog(
          id: 'l1',
          startDate: DateTime(2026, 1, 1),
          endDate: DateTime(2026, 1, 4),
          createdAt: DateTime(2026, 1, 1),
        ),
        CycleLog(
          id: 'l2',
          startDate: DateTime(2026, 1, 31), // +30 days
          endDate: DateTime(2026, 2, 3),
          createdAt: DateTime(2026, 1, 31),
        ),
        CycleLog(
          id: 'l3',
          startDate: DateTime(2026, 3, 4), // +32 days -> avg = 31 days
          endDate: DateTime(2026, 3, 7),
          createdAt: DateTime(2026, 3, 4),
        ),
      ];

      final prediction = CyclePredictionEngine.predict(
        profile: baseProfile,
        logs: logs,
        referenceDate: DateTime(2026, 3, 20),
      );

      expect(prediction.effectiveCycleLength, 31);
      expect(prediction.effectivePeriodLength, 4);
      expect(prediction.nextPeriodStartDate, DateTime(2026, 4, 4));
      expect(prediction.estimatedOvulationDate, DateTime(2026, 3, 21));
    });

    test('handles overdue periods and short cycles safely', () {
      final shortProfile = baseProfile.copyWith(
        averageCycleLength: 21,
        averagePeriodLength: 5,
      );
      final logs = [
        CycleLog(
          id: 'l1',
          startDate: DateTime(2026, 5, 1),
          createdAt: DateTime(2026, 5, 1),
        ),
      ];

      final overdue = CyclePredictionEngine.predict(
        profile: shortProfile,
        logs: logs,
        referenceDate: DateTime(2026, 5, 25),
      );

      expect(overdue.nextPeriodStartDate, DateTime(2026, 5, 22));
      expect(overdue.daysUntilNextPeriod, -3);
      expect(overdue.currentPhase, CyclePhase.luteal);
      expect(
        overdue.estimatedOvulationDate!.isBefore(DateTime(2026, 5, 6)),
        isFalse,
      );
    });
  });
}
