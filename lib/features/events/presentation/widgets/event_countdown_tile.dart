import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';
import 'package:vdzu/features/events/domain/services/event_countdown_calculator.dart';

/// Live countdown card for an individual birthday, anniversary, or custom event.
class EventCountdownTile extends StatelessWidget {
  const EventCountdownTile({
    super.key,
    required this.countdown,
    required this.onTap,
    required this.onDelete,
  });

  final EventCountdown countdown;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final event = countdown.event;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final dateFmt = DateFormat('EEE, MMM d, y');

    final (icon, accent) = switch (event.type) {
      EventType.birthday => (Icons.cake_rounded, AppColors.eventsAccent),
      EventType.anniversary => (Icons.favorite_rounded, AppColors.cycleAccent),
      EventType.custom => (Icons.event_rounded, colorScheme.primary),
    };

    final daysBadge = switch (countdown.daysRemaining) {
      0 => 'Today!',
      1 => 'Tomorrow',
      > 1 => '${countdown.daysRemaining}d',
      _ => '${-countdown.daysRemaining}d ago',
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            event.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (event.googleCalendarEventId != null)
                          Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: Tooltip(
                              message: 'Synced with Google Calendar',
                              child: Icon(
                                Icons.cloud_done_outlined,
                                size: 16,
                                color: colorScheme.primary,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dateFmt.format(countdown.nextOccurrence),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (countdown.milestoneLabel != null)
                          _InfoTag(
                            label: countdown.milestoneLabel!,
                            color: accent,
                          ),
                        if (event.isRecurringAnnual)
                          _InfoTag(
                            label: 'Annual',
                            color: colorScheme.secondary,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: countdown.isToday
                          ? accent
                          : accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      daysBadge,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: countdown.isToday ? Colors.white : accent,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: 'Delete event',
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: colorScheme.error,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTag extends StatelessWidget {
  const _InfoTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
