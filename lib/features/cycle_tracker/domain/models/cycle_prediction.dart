import 'package:freezed_annotation/freezed_annotation.dart';

part 'cycle_prediction.freezed.dart';

enum CyclePhase {
  menstrual('Menstrual', 'Period days — prioritize rest and comfort'),
  follicular('Follicular', 'Energy gradually rising toward mid-cycle'),
  ovulation('Ovulation', 'Peak fertile window around ovulation'),
  luteal('Luteal', 'Post-ovulation phase leading up to next period'),
  noData('No Logs Yet', 'Log a period start date to generate predictions');

  const CyclePhase(this.label, this.description);

  final String label;
  final String description;
}

@freezed
abstract class CyclePrediction with _$CyclePrediction {
  const factory CyclePrediction({
    required CyclePhase currentPhase,
    int? currentCycleDay,
    required int effectiveCycleLength,
    required int effectivePeriodLength,
    DateTime? lastPeriodStartDate,
    DateTime? nextPeriodStartDate,
    DateTime? nextPeriodEndDate,
    int? daysUntilNextPeriod,
    DateTime? estimatedOvulationDate,
    DateTime? fertileWindowStart,
    DateTime? fertileWindowEnd,
    @Default(<DateTime>{}) Set<DateTime> loggedPeriodDates,
    @Default(<DateTime>{}) Set<DateTime> predictedPeriodDates,
    @Default(<DateTime>{}) Set<DateTime> fertileDates,
  }) = _CyclePrediction;
}
