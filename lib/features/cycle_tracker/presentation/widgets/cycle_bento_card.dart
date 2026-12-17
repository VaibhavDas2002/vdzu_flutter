import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/core/widgets/bento_card.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_prediction.dart';
import 'package:vdzu/features/cycle_tracker/presentation/providers/cycle_providers.dart';

/// Home Dashboard Bento summary card for the Multi-Person Cycle Tracker.
class CycleBentoCard extends ConsumerWidget {
  const CycleBentoCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(activeCycleProfileProvider);
    final predictionAsync = ref.watch(activeCyclePredictionProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = profile != null
        ? Color(profile.colorValue)
        : AppColors.cycleAccent;

    return BentoCard(
      title: 'Cycle Tracker',
      icon: Icons.water_drop_rounded,
      accentColor: accent,
      onTap: () => context.go('/cycle'),
      trailing: profile != null
          ? Chip(
              visualDensity: VisualDensity.compact,
              label: Text(profile.name),
            )
          : null,
      child: profile == null
          ? Text(
              'Add one or more profiles to track period logs, phases, and fertile windows.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            )
          : predictionAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: LinearProgressIndicator(),
              ),
              error: (err, _) => Text(
                err.toString(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.error,
                ),
              ),
              data: (prediction) {
                if (prediction == null ||
                    prediction.currentPhase == CyclePhase.noData) {
                  return Text(
                    'No cycle logs recorded for ${profile.name} yet. Tap to log your first period.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  );
                }

                final days = prediction.daysUntilNextPeriod;
                final headline = switch (days) {
                  null => 'No prediction',
                  0 => 'Period today',
                  1 => '1 day until period',
                  > 1 => '$days days until period',
                  _ => '${-days}d late',
                };

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      headline,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            prediction.currentPhase.label,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: accent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (prediction.currentCycleDay != null)
                          Text(
                            'Day ${prediction.currentCycleDay}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                    if (prediction.nextPeriodStartDate != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Next: ${DateFormat('MMM d').format(prediction.nextPeriodStartDate!)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
    );
  }
}
