import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/extensions/context_extensions.dart';
import 'package:vdzu/core/services/firestore_service.dart';
import 'package:vdzu/core/services/notification_service.dart';
import 'package:vdzu/core/theme/theme_provider.dart';
import 'package:vdzu/core/widgets/confirmation_dialog.dart';
import 'package:vdzu/core/widgets/vdzu_logo.dart';
import 'package:vdzu/features/auth/domain/app_user.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/settings/presentation/providers/settings_providers.dart';

/// Account, Google Calendar permissions, notifications, and appearance settings.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final themeMode = ref.watch(themeModeControllerProvider);
    final calendarPermAsync = ref.watch(calendarPermissionControllerProvider);
    final calendarTarget = ref.watch(calendarTargetControllerProvider);
    final authActionState = ref.watch(authControllerProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SectionHeader(title: 'Google Account'),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: colorScheme.primaryContainer,
                    backgroundImage: user?.photoUrl != null
                        ? NetworkImage(user!.photoUrl!)
                        : null,
                    child: user?.photoUrl == null
                        ? Text(
                            _initials(user?.displayName ?? user?.email ?? 'V'),
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.displayName?.isNotEmpty == true
                              ? user!.displayName!
                              : 'VDZU User',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user?.email ?? 'Signed in',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const _SectionHeader(title: 'Google Calendar Integration'),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.event_available_rounded,
                    color: calendarPermAsync.value ==
                            CalendarPermissionStatus.connected
                        ? colorScheme.primary
                        : colorScheme.error,
                  ),
                  title: const Text('Calendar Scope Permission'),
                  subtitle: Text(
                    calendarPermAsync.when(
                      data: (status) => switch (status) {
                        CalendarPermissionStatus.connected =>
                          'Connected (calendar.events authorized)',
                        CalendarPermissionStatus.needsPermission =>
                          'Permission needed to sync events',
                        CalendarPermissionStatus.checking =>
                          'Checking authorization...',
                      },
                      loading: () => 'Requesting Google Calendar permission...',
                      error: (err, _) => err.toString(),
                    ),
                  ),
                  trailing: FilledButton.tonal(
                    onPressed: calendarPermAsync.isLoading
                        ? null
                        : () async {
                            final ok = await ref
                                .read(
                                  calendarPermissionControllerProvider.notifier,
                                )
                                .requestOrRefresh();
                            if (!context.mounted) return;
                            context.showSnackBar(
                              ok
                                  ? 'Google Calendar permission verified.'
                                  : 'Unable to verify Calendar permission.',
                              isError: !ok,
                            );
                          },
                    child: const Text('Re-sync'),
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Target Sync Calendar',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Choose whether VDZU writes events to a dedicated "${AppConstants.dedicatedCalendarName}" calendar or your Primary calendar.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SegmentedButton<CalendarTargetMode>(
                        segments: const [
                          ButtonSegment(
                            value: CalendarTargetMode.dedicated,
                            label: Text('VDZU Events'),
                            icon: Icon(Icons.folder_special_outlined),
                          ),
                          ButtonSegment(
                            value: CalendarTargetMode.primary,
                            label: Text('Primary'),
                            icon: Icon(Icons.calendar_today_outlined),
                          ),
                        ],
                        selected: {calendarTarget},
                        onSelectionChanged: (selected) {
                          ref
                              .read(calendarTargetControllerProvider.notifier)
                              .setMode(selected.first);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _SectionHeader(title: 'Appearance & Notifications'),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Theme Mode',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.system,
                              label: Text('System'),
                              icon: Icon(Icons.brightness_auto_outlined),
                            ),
                            ButtonSegment(
                              value: ThemeMode.light,
                              label: Text('Light'),
                              icon: Icon(Icons.light_mode_outlined),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              label: Text('Dark'),
                              icon: Icon(Icons.dark_mode_outlined),
                            ),
                          ],
                          selected: {themeMode},
                          onSelectionChanged: (selected) {
                            ref
                                .read(themeModeControllerProvider.notifier)
                                .setThemeMode(selected.first);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Local Reminder Permissions'),
                  subtitle: const Text(
                    'Enable device alerts for cycle and event reminders',
                  ),
                  trailing: TextButton(
                    onPressed: () async {
                      final granted = await ref
                          .read(notificationServiceProvider)
                          .requestPermissions();
                      if (!context.mounted) return;
                      context.showSnackBar(
                        granted
                            ? 'Notification permissions enabled.'
                            : 'Notifications remain disabled in system settings.',
                      );
                    },
                    child: const Text('Check'),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.cloud_done_outlined),
                  title: const Text('Cloud Firestore Connection'),
                  subtitle: const Text(
                    'Test live database write & readback for your account',
                  ),
                  trailing: TextButton(
                    onPressed: user == null
                        ? null
                        : () async {
                            try {
                              final elapsed = await ref
                                  .read(firestoreHealthServiceProvider)
                                  .verifyConnectionAndWrite(user.uid);
                              if (!context.mounted) return;
                              context.showSnackBar(
                                'Firestore write & read verified in ${elapsed.inMilliseconds} ms.',
                              );
                            } catch (err) {
                              if (!context.mounted) return;
                              context.showSnackBar(
                                err.toString(),
                                isError: true,
                              );
                            }
                          },
                    child: const Text('Test'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: authActionState.isLoading
                ? null
                : () async {
                    final confirmed = await showConfirmationDialog(
                      context,
                      title: 'Sign out of VDZU?',
                      message:
                          'Local scheduled reminders on this device will be cleared. Your cloud data stays safe in your account.',
                      confirmLabel: 'Sign Out',
                      isDestructive: true,
                    );
                    if (!confirmed) return;
                    await ref.read(authControllerProvider.notifier).signOut();
                  },
            style: OutlinedButton.styleFrom(
              foregroundColor: colorScheme.error,
              side: BorderSide(color: colorScheme.error.withValues(alpha: 0.5)),
              minimumSize: const Size.fromHeight(50),
            ),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Sign Out'),
          ),
          const SizedBox(height: 24),
          Center(
            child: Column(
              children: [
                const VdzuLogo(size: 36, borderRadius: 10),
                const SizedBox(height: 8),
                Text(
                  '${AppConstants.appName} • Material Design 3',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _initials(String source) {
    final trimmed = source.trim();
    if (trimmed.isEmpty) return 'V';
    return trimmed.characters.first.toUpperCase();
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: Theme.of(context).colorScheme.primary,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
