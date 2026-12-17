import 'dart:math' as math;

import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_log.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_prediction.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';

/// Pure Dart menstruation & fertility prediction engine.
///
/// Uses DST-safe calendar-day math and accepts an explicit [referenceDate] so
/// all calculations remain 100% deterministic in unit tests.
abstract final class CyclePredictionEngine {
  static CyclePrediction predict({
    required CycleProfile profile,
    required List<CycleLog> logs,
    DateTime? referenceDate,
  }) {
    final today = (referenceDate ?? DateTime.now()).dateOnly;
    final baseCycleLength = profile.averageCycleLength.clamp(
      AppConstants.minCycleLengthDays,
      AppConstants.maxCycleLengthDays,
    );
    final basePeriodLength = profile.averagePeriodLength.clamp(
      AppConstants.minPeriodLengthDays,
      AppConstants.maxPeriodLengthDays,
    );

    if (logs.isEmpty) {
      return CyclePrediction(
        currentPhase: CyclePhase.noData,
        effectiveCycleLength: baseCycleLength,
        effectivePeriodLength: basePeriodLength,
      );
    }

    // Sort ascending by startDate for chronological interval analysis.
    final sortedLogs = [...logs]
      ..sort((a, b) => a.startDate.dateOnly.compareTo(b.startDate.dateOnly));

    final loggedDates = <DateTime>{};
    final observedPeriodLengths = <int>[];

    for (final log in sortedLogs) {
      final start = log.startDate.dateOnly;
      final end = log.endDate?.dateOnly;
      if (end != null && !end.isBefore(start)) {
        final durationDays = math.min(
          start.calendarDaysTo(end) + 1,
          AppConstants.maxPeriodLengthDays,
        );
        observedPeriodLengths.add(durationDays);
        for (var i = 0; i < durationDays; i++) {
          loggedDates.add(start.addCalendarDays(i));
        }
      } else {
        final fallbackLength = basePeriodLength;
        for (var i = 0; i < fallbackLength; i++) {
          loggedDates.add(start.addCalendarDays(i));
        }
      }
    }

    // Compute observed cycle intervals between consecutive log start dates.
    final observedCycleLengths = <int>[];
    for (var i = 1; i < sortedLogs.length; i++) {
      final prevStart = sortedLogs[i - 1].startDate.dateOnly;
      final currStart = sortedLogs[i].startDate.dateOnly;
      final diff = prevStart.calendarDaysTo(currStart);
      if (diff >= AppConstants.minCycleLengthDays &&
          diff <= AppConstants.maxCycleLengthDays) {
        observedCycleLengths.add(diff);
      }
    }

    // Use up to last 6 observed cycles when available, otherwise profile default.
    final effectiveCycleLength = observedCycleLengths.isNotEmpty
        ? _roundedRecentAverage(observedCycleLengths, maxSamples: 6)
        : baseCycleLength;

    final effectivePeriodLength = observedPeriodLengths.isNotEmpty
        ? _roundedRecentAverage(observedPeriodLengths, maxSamples: 6)
        : basePeriodLength;

    final latestLog = sortedLogs.last;
    final lastStart = latestLog.startDate.dateOnly;
    final nextStart = lastStart.addCalendarDays(effectiveCycleLength);
    final nextEnd = nextStart.addCalendarDays(effectivePeriodLength - 1);
    final daysUntilNext = today.calendarDaysTo(nextStart);

    // Standard ~14-day luteal offset, clamped safely for shorter cycles.
    final rawOvulation = nextStart.addCalendarDays(-14);
    final minOvulation = lastStart.addCalendarDays(effectivePeriodLength);
    final ovulationDate = rawOvulation.isBefore(minOvulation)
        ? minOvulation
        : rawOvulation;

    final rawFertileStart = ovulationDate.addCalendarDays(-5);
    final fertileStart = rawFertileStart.isBefore(lastStart)
        ? lastStart
        : rawFertileStart;
    final fertileEnd = ovulationDate.addCalendarDays(1);

    final predictedPeriodDates = <DateTime>{
      for (var i = 0; i < effectivePeriodLength; i++)
        nextStart.addCalendarDays(i),
    };

    final fertileDates = <DateTime>{};
    final fertileSpan = fertileStart.calendarDaysTo(fertileEnd) + 1;
    for (var i = 0; i < fertileSpan; i++) {
      fertileDates.add(fertileStart.addCalendarDays(i));
    }

    final rawCycleDay = lastStart.calendarDaysTo(today) + 1;
    final currentCycleDay = rawCycleDay < 1 ? null : rawCycleDay;

    final currentPhase = _determinePhase(
      today: today,
      latestLog: latestLog,
      lastStart: lastStart,
      effectivePeriodLength: effectivePeriodLength,
      ovulationDate: ovulationDate,
    );

    return CyclePrediction(
      currentPhase: currentPhase,
      currentCycleDay: currentCycleDay,
      effectiveCycleLength: effectiveCycleLength,
      effectivePeriodLength: effectivePeriodLength,
      lastPeriodStartDate: lastStart,
      nextPeriodStartDate: nextStart,
      nextPeriodEndDate: nextEnd,
      daysUntilNextPeriod: daysUntilNext,
      estimatedOvulationDate: ovulationDate,
      fertileWindowStart: fertileStart,
      fertileWindowEnd: fertileEnd,
      loggedPeriodDates: Set.unmodifiable(loggedDates),
      predictedPeriodDates: Set.unmodifiable(predictedPeriodDates),
      fertileDates: Set.unmodifiable(fertileDates),
    );
  }

  static CyclePhase _determinePhase({
    required DateTime today,
    required CycleLog latestLog,
    required DateTime lastStart,
    required int effectivePeriodLength,
    required DateTime ovulationDate,
  }) {
    if (today.isBefore(lastStart)) {
      return CyclePhase.luteal;
    }

    final explicitEnd = latestLog.endDate?.dateOnly;
    final menstrualEnd = (explicitEnd != null && !explicitEnd.isBefore(lastStart))
        ? explicitEnd
        : lastStart.addCalendarDays(effectivePeriodLength - 1);

    if (!today.isAfter(menstrualEnd)) {
      return CyclePhase.menstrual;
    }

    final ovulationStart = ovulationDate.addCalendarDays(-1);
    final ovulationEnd = ovulationDate.addCalendarDays(1);
    if (!today.isBefore(ovulationStart) && !today.isAfter(ovulationEnd)) {
      return CyclePhase.ovulation;
    }

    if (today.isBefore(ovulationStart)) {
      return CyclePhase.follicular;
    }

    return CyclePhase.luteal;
  }

  static int _roundedRecentAverage(List<int> values, {required int maxSamples}) {
    final slice = values.length > maxSamples
        ? values.sublist(values.length - maxSamples)
        : values;
    final sum = slice.fold<int>(0, (acc, value) => acc + value);
    return (sum / slice.length).round();
  }
}
