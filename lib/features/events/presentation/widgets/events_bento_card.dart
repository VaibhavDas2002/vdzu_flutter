import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/core/widgets/bento_card.dart';
import 'package:vdzu/features/events/presentation/providers/events_providers.dart';

/// Home Dashboard Bento summary card for the next upcoming Birthday or Event.
class EventsBentoCard extends ConsumerWidget {
  const EventsBentoCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countdownsAsync = ref.watch(sortedEventCountdownsProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BentoCard(
      title: 'Birthdays & Events',
      icon: Icons.celebration_rounded,
      accentColor: AppColors.eventsAccent,
      onTap: () => context.go('/events'),
      child: countdownsAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: LinearProgressIndicator(),
        ),
        error: (err, _) => Text(
          err.toString(),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.error),
        ),
        data: (countdowns) {
          final upcoming = countdowns.where((c) => !c.isElapsed).toList();
          if (upcoming.isEmpty) {
            return Text(
              'Track birthdays, anniversaries, and sync directly with Google Calendar.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            );
          }

          final next = upcoming.first;
          final badge = switch (next.daysRemaining) {
            0 => 'Today!',
            1 => 'Tomorrow',
            _ => 'In ${next.daysRemaining} days',
          };

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      next.event.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.eventsAccent.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badge,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppColors.eventsAccent,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                [
                  DateFormat('EEE, MMM d').format(next.nextOccurrence),
                  if (next.milestoneLabel != null) next.milestoneLabel!,
                ].join(' • '),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              if (upcoming.length > 1) ...[
                const SizedBox(height: 6),
                Text(
                  '+${upcoming.length - 1} more upcoming',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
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
