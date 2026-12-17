import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/extensions/context_extensions.dart';
import 'package:vdzu/core/services/notification_service.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/core/widgets/confirmation_dialog.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';
import 'package:vdzu/features/cycle_tracker/presentation/providers/cycle_providers.dart';
import 'package:vdzu/features/cycle_tracker/presentation/widgets/profile_switcher_bar.dart';

/// Add, edit, or delete screen for a multi-person [CycleProfile].
class CycleProfileFormScreen extends ConsumerStatefulWidget {
  const CycleProfileFormScreen({super.key, this.existingProfile});

  final CycleProfile? existingProfile;

  @override
  ConsumerState<CycleProfileFormScreen> createState() =>
      _CycleProfileFormScreenState();
}

class _CycleProfileFormScreenState
    extends ConsumerState<CycleProfileFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _relationCtrl;
  late String _avatarKey;
  late int _colorValue;
  late int _cycleLength;
  late int _periodLength;
  late bool _remindersEnabled;
  late int _reminderDaysBefore;
  bool _saving = false;

  static const List<String> _avatarKeys = [
    'person',
    'favorite',
    'spa',
    'face',
    'star',
    'sparkle',
  ];

  static const List<String> _relationPresets = [
    'Self',
    'Partner',
    'Family',
    'Daughter',
    'Friend',
  ];

  bool get _isEditing => widget.existingProfile != null;

  @override
  void initState() {
    super.initState();
    final profile = widget.existingProfile;
    _nameCtrl = TextEditingController(text: profile?.name ?? '');
    _relationCtrl = TextEditingController(
      text: profile?.relationshipLabel ?? 'Self',
    );
    _avatarKey = profile?.avatarKey ?? 'person';
    _colorValue =
        profile?.colorValue ?? AppColors.cycleProfilePalette.first.toARGB32();
    _cycleLength =
        profile?.averageCycleLength ?? AppConstants.defaultCycleLengthDays;
    _periodLength =
        profile?.averagePeriodLength ?? AppConstants.defaultPeriodLengthDays;
    _remindersEnabled = profile?.remindersEnabled ?? true;
    _reminderDaysBefore =
        profile?.reminderDaysBefore ??
        AppConstants.defaultCycleReminderDaysBefore;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _relationCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    setState(() => _saving = true);
    try {
      final saved = await ref.read(cycleRepositoryProvider).upsertProfile(
        user.uid,
        existingId: widget.existingProfile?.id,
        name: _nameCtrl.text,
        relationshipLabel: _relationCtrl.text,
        avatarKey: _avatarKey,
        colorValue: _colorValue,
        averageCycleLength: _cycleLength,
        averagePeriodLength: _periodLength,
        remindersEnabled: _remindersEnabled,
        reminderDaysBefore: _reminderDaysBefore,
        createdAt: widget.existingProfile?.createdAt,
      );
      await ref
          .read(activeCycleProfileIdControllerProvider.notifier)
          .selectProfile(saved.id);
      if (!mounted) return;
      context.pop();
    } catch (err) {
      if (!mounted) return;
      context.showSnackBar(err.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final user = ref.read(currentUserProvider);
    final profile = widget.existingProfile;
    if (user == null || profile == null) return;

    final confirmed = await showConfirmationDialog(
      context,
      title: 'Delete "${profile.name}"?',
      message:
          'This permanently deletes this profile and all its cycle log history.',
      confirmLabel: 'Delete',
      isDestructive: true,
    );
    if (!confirmed) return;

    setState(() => _saving = true);
    try {
      await ref.read(notificationServiceProvider).cancelCycleReminder(profile.id);
      await ref.read(cycleRepositoryProvider).deleteProfile(user.uid, profile.id);
      if (!mounted) return;
      context.pop();
    } catch (err) {
      if (!mounted) return;
      context.showSnackBar(err.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Profile' : 'New Cycle Profile'),
        actions: [
          if (_isEditing)
            IconButton(
              tooltip: 'Delete profile',
              onPressed: _saving ? null : _delete,
              icon: Icon(Icons.delete_outline_rounded, color: colorScheme.error),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Profile Name *',
                hintText: 'e.g., Me, Maya, Partner',
              ),
              validator: (val) =>
                  (val == null || val.trim().isEmpty) ? 'Name is required' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _relationCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Relationship Label',
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final rel in _relationPresets)
                  ChoiceChip(
                    label: Text(rel),
                    selected: _relationCtrl.text.trim() == rel,
                    onSelected: (_) => setState(() => _relationCtrl.text = rel),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'Avatar Icon',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              children: [
                for (final key in _avatarKeys)
                  ChoiceChip(
                    showCheckmark: false,
                    selected: _avatarKey == key,
                    selectedColor: Color(_colorValue).withValues(alpha: 0.2),
                    label: Icon(
                      iconForCycleAvatar(key),
                      color: _avatarKey == key ? Color(_colorValue) : null,
                    ),
                    onSelected: (_) => setState(() => _avatarKey = key),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'Color Tag',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              children: [
                for (final color in AppColors.cycleProfilePalette)
                  GestureDetector(
                    onTap: () => setState(() => _colorValue = color.toARGB32()),
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: color,
                      child: _colorValue == color.toARGB32()
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 20,
                            )
                          : null,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Average Cycle Length'),
                        Text(
                          '$_cycleLength days',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      min: AppConstants.minCycleLengthDays.toDouble(),
                      max: AppConstants.maxCycleLengthDays.toDouble(),
                      divisions:
                          AppConstants.maxCycleLengthDays -
                          AppConstants.minCycleLengthDays,
                      value: _cycleLength.toDouble(),
                      onChanged: (v) => setState(() => _cycleLength = v.round()),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Average Period Length'),
                        Text(
                          '$_periodLength days',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      min: AppConstants.minPeriodLengthDays.toDouble(),
                      max: AppConstants.maxPeriodLengthDays.toDouble(),
                      divisions:
                          AppConstants.maxPeriodLengthDays -
                          AppConstants.minPeriodLengthDays,
                      value: _periodLength.toDouble(),
                      onChanged: (v) =>
                          setState(() => _periodLength = v.round()),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Period Reminder Notifications'),
                    subtitle: const Text(
                      'Local alert before next predicted period',
                    ),
                    value: _remindersEnabled,
                    onChanged: (val) => setState(() => _remindersEnabled = val),
                  ),
                  if (_remindersEnabled)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: DropdownButtonFormField<int>(
                        initialValue: _reminderDaysBefore,
                        decoration: const InputDecoration(
                          labelText: 'Notify Days Before',
                        ),
                        items: const [
                          DropdownMenuItem(value: 0, child: Text('Day of period')),
                          DropdownMenuItem(value: 1, child: Text('1 day before')),
                          DropdownMenuItem(value: 2, child: Text('2 days before')),
                          DropdownMenuItem(value: 3, child: Text('3 days before')),
                          DropdownMenuItem(value: 5, child: Text('5 days before')),
                          DropdownMenuItem(value: 7, child: Text('1 week before')),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _reminderDaysBefore = val);
                          }
                        },
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_rounded),
              label: Text(_isEditing ? 'Save Profile' : 'Create Profile'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
