import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/extensions/context_extensions.dart';
import 'package:vdzu/core/router/route_names.dart';
import 'package:vdzu/core/services/notification_service.dart';
import 'package:vdzu/core/widgets/async_value_widget.dart';
import 'package:vdzu/core/widgets/confirmation_dialog.dart';
import 'package:vdzu/core/widgets/empty_state_view.dart';
import 'package:vdzu/features/auth/domain/app_user.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/events/domain/services/event_countdown_calculator.dart';
import 'package:vdzu/features/events/presentation/providers/events_providers.dart';
import 'package:vdzu/features/events/presentation/screens/calendar_import_sheet.dart';
import 'package:vdzu/features/events/presentation/widgets/event_countdown_tile.dart';

/// Birthday & Event Tracker screen with live countdowns and Google Calendar sync.
class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countdownsAsync = ref.watch(sortedEventCountdownsProvider);
    final syncState = ref.watch(calendarSyncControllerProvider);
    final calendarPerm = ref.watch(calendarPermissionControllerProvider).value;
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Birthdays & Events'),
        actions: [
          IconButton(
            tooltip: 'Sync with Google Calendar',
            onPressed: syncState.isLoading
                ? null
                : () => _handleSync(context, ref),
            icon: syncState.isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync_rounded),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push(RouteNames.settingsPath),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/events/add'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Event'),
      ),
      body: AsyncValueWidget<List<EventCountdown>>(
        value: countdownsAsync,
        onRetry: () => ref.invalidate(trackedEventsProvider),
        data: (countdowns) {
          return CustomScrollView(
            slivers: [
              if (calendarPerm == CalendarPermissionStatus.needsPermission)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  sliver: SliverToBoxAdapter(
                    child: Card(
                      color: Theme.of(
                        context,
                      ).colorScheme.secondaryContainer.withValues(alpha: 0.6),
                      child: ListTile(
                        leading: const Icon(Icons.calendar_month_outlined),
                        title: const Text('Connect Google Calendar'),
                        subtitle: const Text(
                          'Grant Calendar permission to push VDZU events and import birthdays.',
                        ),
                        trailing: FilledButton.tonal(
                          onPressed: () => _handleSync(context, ref),
                          child: const Text('Connect'),
                        ),
                      ),
                    ),
                  ),
                ),
              if (countdowns.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyStateView(
                    icon: Icons.celebration_outlined,
                    title: 'No birthdays or events yet',
                    subtitle:
                        'Add special dates with custom reminders or import them straight from Google Calendar.',
                    actionLabel: 'Add Event',
                    onAction: () => context.push('/events/add'),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                  sliver: SliverList.separated(
                    itemCount: countdowns.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final countdown = countdowns[index];
                      return EventCountdownTile(
                        countdown: countdown,
                        onTap: () => context.push(
                          '/events/edit/${countdown.event.id}',
                          extra: countdown.event,
                        ),
                        onDelete: () async {
                          if (user == null) return;
                          final confirmed = await showConfirmationDialog(
                            context,
                            title: 'Delete "${countdown.event.title}"?',
                            message:
                                'This removes the event and its scheduled reminders from VDZU.',
                            confirmLabel: 'Delete',
                            isDestructive: true,
                          );
                          if (!confirmed) return;
                          try {
                            await ref
                                .read(notificationServiceProvider)
                                .cancelEventReminders(
                                  countdown.event.id,
                                  countdown.event.reminderOffsets,
                                );
                            await ref
                                .read(eventsRepositoryProvider)
                                .deleteEvent(user.uid, countdown.event.id);
                          } catch (err) {
                            if (context.mounted) {
                              context.showSnackBar(
                                err.toString(),
                                isError: true,
                              );
                            }
                          }
                        },
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _handleSync(BuildContext context, WidgetRef ref) async {
    final result = await ref
        .read(calendarSyncControllerProvider.notifier)
        .syncNow();
    if (!context.mounted) return;

    final syncState = ref.read(calendarSyncControllerProvider);
    if (syncState.hasError) {
      context.showSnackBar(syncState.error.toString(), isError: true);
      return;
    }
    if (result == null) return;

    final summary =
        'Synced ${result.pushedCount} event(s) to Google Calendar'
        '${result.updatedLocalCount > 0 ? ', updated ${result.updatedLocalCount}' : ''}.';
    context.showSnackBar(summary);

    if (result.importCandidates.isNotEmpty) {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) =>
            CalendarImportSheet(candidates: result.importCandidates),
      );
    }
  }
}
