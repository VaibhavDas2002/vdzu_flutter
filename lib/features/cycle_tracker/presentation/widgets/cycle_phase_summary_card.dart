import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_prediction.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';

/// Displays current cycle phase, cycle day, next period countdown, and fertility dates.
class CyclePhaseSummaryCard extends StatelessWidget {
  const CyclePhaseSummaryCard({
    super.key,
    required this.profile,
    required this.prediction,
  });

  final CycleProfile profile;
  final CyclePrediction prediction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = Color(profile.colorValue);
    final dateFmt = DateFormat('MMM d');

    final countdownHeadline = _countdownText(prediction.daysUntilNextPeriod);

    return Card(
      color: accent.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    prediction.currentPhase.label,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (prediction.currentCycleDay != null)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text('Cycle Day ${prediction.currentCycleDay}'),
                  ),
                const Spacer(),
                Text(
                  '${prediction.effectiveCycleLength}d cycle',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              countdownHeadline,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              prediction.currentPhase.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            if (prediction.nextPeriodStartDate != null) ...[
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  _StatPill(
                    icon: Icons.water_drop_outlined,
                    color: accent,
                    label:
                        'Next Period: ${dateFmt.format(prediction.nextPeriodStartDate!)}',
                  ),
                  if (prediction.estimatedOvulationDate != null)
                    _StatPill(
                      icon: Icons.brightness_high_rounded,
                      color: AppColors.ovulationAccent,
                      label:
                          'Ovulation: ${dateFmt.format(prediction.estimatedOvulationDate!)}',
                    ),
                  if (prediction.fertileWindowStart != null &&
                      prediction.fertileWindowEnd != null)
                    _StatPill(
                      icon: Icons.eco_outlined,
                      color: AppColors.fertileAccent,
                      label:
                          'Fertile: ${dateFmt.format(prediction.fertileWindowStart!)} - ${dateFmt.format(prediction.fertileWindowEnd!)}',
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _countdownText(int? daysUntilNext) {
    if (daysUntilNext == null) {
      return 'No period logs yet';
    }
    if (daysUntilNext == 0) {
      return 'Predicted period starts today';
    }
    if (daysUntilNext == 1) {
      return 'Next period in 1 day';
    }
    if (daysUntilNext > 1) {
      return 'Next period in $daysUntilNext days';
    }
    final lateDays = -daysUntilNext;
    return 'Period is $lateDays ${lateDays == 1 ? 'day' : 'days'} late';
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
