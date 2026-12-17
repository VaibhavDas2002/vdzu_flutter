import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/core/router/route_names.dart';
import 'package:vdzu/core/widgets/async_value_widget.dart';
import 'package:vdzu/core/widgets/empty_state_view.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_log.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';
import 'package:vdzu/features/cycle_tracker/domain/services/cycle_prediction_engine.dart';
import 'package:vdzu/features/cycle_tracker/presentation/providers/cycle_providers.dart';
import 'package:vdzu/features/cycle_tracker/presentation/screens/cycle_log_sheet.dart';
import 'package:vdzu/features/cycle_tracker/presentation/widgets/cycle_calendar_view.dart';
import 'package:vdzu/features/cycle_tracker/presentation/widgets/cycle_phase_summary_card.dart';
import 'package:vdzu/features/cycle_tracker/presentation/widgets/profile_switcher_bar.dart';

/// Multi-person Period & Menstruation Cycle Tracker screen.
class CycleTrackerScreen extends ConsumerStatefulWidget {
  const CycleTrackerScreen({super.key});

  @override
  ConsumerState<CycleTrackerScreen> createState() => _CycleTrackerScreenState();
}

class _CycleTrackerScreenState extends ConsumerState<CycleTrackerScreen> {
  DateTime _focusedDay = DateTime.now().dateOnly;
  DateTime _selectedDay = DateTime.now().dateOnly;

  @override
  Widget build(BuildContext context) {
    final profilesAsync = ref.watch(cycleProfilesProvider);
    final activeProfile = ref.watch(activeCycleProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cycle Tracker'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push(RouteNames.settingsPath),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      floatingActionButton: activeProfile == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _openLogSheet(
                context,
                profile: activeProfile,
                initialDate: _selectedDay,
              ),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Log Period'),
            ),
      body: AsyncValueWidget<List<CycleProfile>>(
        value: profilesAsync,
        onRetry: () => ref.invalidate(cycleProfilesProvider),
        data: (profiles) {
          if (profiles.isEmpty || activeProfile == null) {
            return EmptyStateView(
              icon: Icons.water_drop_outlined,
              title: 'No cycle profiles yet',
              subtitle:
                  'Create a profile for yourself, your partner, or family members to track cycles and predictions separately.',
              actionLabel: 'Create First Profile',
              onAction: () => context.push('/cycle/profile/add'),
            );
          }

          final logsAsync = ref.watch(
            cycleLogsForProfileProvider(activeProfile.id),
          );

          return AsyncValueWidget<List<CycleLog>>(
            value: logsAsync,
            onRetry: () =>
                ref.invalidate(cycleLogsForProfileProvider(activeProfile.id)),
            data: (logs) {
              final prediction = CyclePredictionEngine.predict(
                profile: activeProfile,
                logs: logs,
              );
              final accent = Color(activeProfile.colorValue);
              final selectedDayLog = _findLogCoveringDay(logs, _selectedDay);

              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                children: [
                  ProfileSwitcherBar(
                    profiles: profiles,
                    activeProfileId: activeProfile.id,
                    onSelect: (profile) => ref
                        .read(activeCycleProfileIdControllerProvider.notifier)
                        .selectProfile(profile.id),
                    onAddProfile: () => context.push('/cycle/profile/add'),
                    onEditProfile: (profile) => context.push(
                      '/cycle/profile/edit/${profile.id}',
                      extra: profile,
                    ),
                  ),
                  const SizedBox(height: 14),
                  CyclePhaseSummaryCard(
                    profile: activeProfile,
                    prediction: prediction,
                  ),
                  const SizedBox(height: 14),
                  CycleCalendarView(
                    focusedDay: _focusedDay,
                    selectedDay: _selectedDay,
                    accentColor: accent,
                    prediction: prediction,
                    onDaySelected: (selected, focused) {
                      setState(() {
                        _selectedDay = selected.dateOnly;
                        _focusedDay = focused.dateOnly;
                      });
                    },
                    onPageChanged: (focused) {
                      setState(() => _focusedDay = focused.dateOnly);
                    },
                  ),
                  const SizedBox(height: 14),
                  _SelectedDayActionCard(
                    selectedDay: _selectedDay,
                    matchingLog: selectedDayLog,
                    onOpenSheet: () => _openLogSheet(
                      context,
                      profile: activeProfile,
                      initialDate: _selectedDay,
                      existingLog: selectedDayLog,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Recent Period Logs',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (logs.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Text(
                          'No logs yet for ${activeProfile.name}. Tap "Log Period" to record your first cycle.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                  else
                    for (final log in logs) ...[
                      _CycleLogTile(
                        log: log,
                        accentColor: accent,
                        onTap: () => _openLogSheet(
                          context,
                          profile: activeProfile,
                          initialDate: log.startDate,
                          existingLog: log,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                ],
              );
            },
          );
        },
      ),
    );
  }

  CycleLog? _findLogCoveringDay(List<CycleLog> logs, DateTime day) {
    final normalized = day.dateOnly;
    for (final log in logs) {
      final start = log.startDate.dateOnly;
      final end = log.endDate?.dateOnly ?? start;
      if (!normalized.isBefore(start) && !normalized.isAfter(end)) {
        return log;
      }
    }
    return null;
  }

  Future<void> _openLogSheet(
    BuildContext context, {
    required CycleProfile profile,
    required DateTime initialDate,
    CycleLog? existingLog,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => CycleLogSheet(
        profile: profile,
        initialStartDate: initialDate,
        existingLog: existingLog,
      ),
    );
  }
}

class _SelectedDayActionCard extends StatelessWidget {
  const _SelectedDayActionCard({
    required this.selectedDay,
    required this.matchingLog,
    required this.onOpenSheet,
  });

  final DateTime selectedDay;
  final CycleLog? matchingLog;
  final VoidCallback onOpenSheet;

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('EEE, MMM d');
    return Card(
      child: ListTile(
        leading: const Icon(Icons.edit_calendar_outlined),
        title: Text(fmt.format(selectedDay)),
        subtitle: Text(
          matchingLog != null
              ? 'Flow: ${matchingLog!.flowIntensity.label} • Mood: ${matchingLog!.mood}'
              : 'No entry logged on this date',
        ),
        trailing: FilledButton.tonal(
          onPressed: onOpenSheet,
          child: Text(matchingLog != null ? 'Edit' : 'Log'),
        ),
      ),
    );
  }
}

class _CycleLogTile extends StatelessWidget {
  const _CycleLogTile({
    required this.log,
    required this.accentColor,
    required this.onTap,
  });

  final CycleLog log;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('MMM d, y');
    final dateRange = log.endDate != null
        ? '${fmt.format(log.startDate)} – ${fmt.format(log.endDate!)}'
        : '${fmt.format(log.startDate)} (Ongoing)';

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: accentColor.withValues(alpha: 0.16),
          child: Icon(Icons.water_drop_rounded, color: accentColor, size: 20),
        ),
        title: Text(
          dateRange,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${log.flowIntensity.label} flow • Mood: ${log.mood}'),
            if (log.symptoms.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  log.symptoms.join(' • '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
