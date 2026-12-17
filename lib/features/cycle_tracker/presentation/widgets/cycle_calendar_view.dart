import 'package:material_ui/material_ui.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_prediction.dart';

/// Interactive M3 calendar highlighting logged period, predicted, fertile, and ovulation days.
class CycleCalendarView extends StatelessWidget {
  const CycleCalendarView({
    super.key,
    required this.focusedDay,
    required this.selectedDay,
    required this.accentColor,
    required this.prediction,
    required this.onDaySelected,
    required this.onPageChanged,
  });

  final DateTime focusedDay;
  final DateTime selectedDay;
  final Color accentColor;
  final CyclePrediction prediction;
  final void Function(DateTime selectedDay, DateTime focusedDay) onDaySelected;
  final ValueChanged<DateTime> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
        child: Column(
          children: [
            TableCalendar<void>(
              firstDay: DateTime(2020, 1, 1),
              lastDay: DateTime(2035, 12, 31),
              focusedDay: focusedDay,
              selectedDayPredicate: (day) => day.isSameCalendarDay(selectedDay),
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
              ),
              startingDayOfWeek: StartingDayOfWeek.monday,
              onDaySelected: onDaySelected,
              onPageChanged: onPageChanged,
              calendarBuilders: CalendarBuilders(
                defaultBuilder: (context, day, _) =>
                    _buildCell(context, day, isSelected: false, isToday: false),
                todayBuilder: (context, day, _) =>
                    _buildCell(context, day, isSelected: false, isToday: true),
                selectedBuilder: (context, day, _) =>
                    _buildCell(context, day, isSelected: true, isToday: false),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 14,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _LegendItem(color: accentColor, label: 'Logged Period'),
                _LegendItem(
                  color: accentColor.withValues(alpha: 0.25),
                  borderColor: accentColor,
                  label: 'Predicted',
                ),
                _LegendItem(
                  color: AppColors.fertileAccent.withValues(alpha: 0.22),
                  borderColor: AppColors.fertileAccent,
                  label: 'Fertile',
                ),
                _LegendItem(
                  color: AppColors.ovulationAccent.withValues(alpha: 0.25),
                  borderColor: AppColors.ovulationAccent,
                  label: 'Ovulation',
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Tap any date to inspect or log period details',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCell(
    BuildContext context,
    DateTime rawDay, {
    required bool isSelected,
    required bool isToday,
  }) {
    final day = rawDay.dateOnly;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final isLogged = prediction.loggedPeriodDates.contains(day);
    final isPredicted = prediction.predictedPeriodDates.contains(day);
    final isOvulation =
        prediction.estimatedOvulationDate?.isSameCalendarDay(day) ?? false;
    final isFertile = prediction.fertileDates.contains(day);

    Color? fillColor;
    Color textColor = colorScheme.onSurface;
    Border? border;

    if (isLogged) {
      fillColor = accentColor;
      textColor = Colors.white;
    } else if (isPredicted) {
      fillColor = accentColor.withValues(alpha: 0.18);
      border = Border.all(color: accentColor, width: 1.4);
    } else if (isOvulation) {
      fillColor = AppColors.ovulationAccent.withValues(alpha: 0.22);
      border = Border.all(color: AppColors.ovulationAccent, width: 1.6);
    } else if (isFertile) {
      fillColor = AppColors.fertileAccent.withValues(alpha: 0.18);
    }

    if (isToday && !isLogged) {
      border = Border.all(color: colorScheme.primary, width: 1.8);
    }

    if (isSelected) {
      border = Border.all(color: colorScheme.onSurface, width: 2.2);
    }

    return Center(
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: fillColor,
          shape: BoxShape.circle,
          border: border,
        ),
        alignment: Alignment.center,
        child: Text(
          '${day.day}',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: textColor,
            fontWeight: isLogged || isOvulation || isToday || isSelected
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.color,
    required this.label,
    this.borderColor,
  });

  final Color color;
  final Color? borderColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: borderColor != null
                ? Border.all(color: borderColor!, width: 1.4)
                : null,
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
