import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/extensions/context_extensions.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';
import 'package:vdzu/features/events/presentation/providers/events_providers.dart';

/// Add or edit screen for birthdays, anniversaries, and custom events.
class EventFormScreen extends ConsumerStatefulWidget {
  const EventFormScreen({super.key, this.existingEvent});

  final TrackedEvent? existingEvent;

  @override
  ConsumerState<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends ConsumerState<EventFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _personCtrl;
  late final TextEditingController _notesCtrl;

  late EventType _type;
  late DateTime _eventDate;
  late bool _hasYear;
  late bool _isRecurringAnnual;
  late Set<int> _reminderOffsets;
  bool _saving = false;

  bool get _isEditing => widget.existingEvent != null;

  @override
  void initState() {
    super.initState();
    final event = widget.existingEvent;
    _titleCtrl = TextEditingController(text: event?.title ?? '');
    _personCtrl = TextEditingController(text: event?.personName ?? '');
    _notesCtrl = TextEditingController(text: event?.notes ?? '');
    _type = event?.type ?? EventType.birthday;
    _eventDate = (event?.eventDate ?? DateTime.now()).dateOnly;
    _hasYear = event?.hasYear ?? true;
    _isRecurringAnnual = event?.isRecurringAnnual ?? true;
    _reminderOffsets = {
      ...(event?.reminderOffsets ?? AppConstants.defaultEventReminderOffsets),
    };
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _personCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _eventDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _eventDate = picked.dateOnly);
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final user = ref.read(currentUserProvider);
    if (user == null) return;

    setState(() => _saving = true);
    try {
      await ref.read(eventsRepositoryProvider).upsertEvent(
        user.uid,
        existingId: widget.existingEvent?.id,
        title: _titleCtrl.text,
        personName: _personCtrl.text,
        eventDate: _eventDate,
        hasYear: _hasYear,
        type: _type,
        isRecurringAnnual: _isRecurringAnnual,
        reminderOffsets: _reminderOffsets.toList(),
        notes: _notesCtrl.text,
        googleCalendarEventId: widget.existingEvent?.googleCalendarEventId,
        googleCalendarId: widget.existingEvent?.googleCalendarId,
        lastSyncedAt: widget.existingEvent?.lastSyncedAt,
        createdAt: widget.existingEvent?.createdAt,
      );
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
    final fmt = _hasYear ? DateFormat('MMM d, y') : DateFormat('MMMM d');

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Event' : 'Add Birthday / Event'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Event Category',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<EventType>(
              segments: [
                for (final t in EventType.values)
                  ButtonSegment(value: t, label: Text(t.label)),
              ],
              selected: {_type},
              onSelectionChanged: (sel) => setState(() => _type = sel.first),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Title *',
                hintText: "e.g., Priya's Birthday, Parents Anniversary",
              ),
              validator: (val) =>
                  (val == null || val.trim().isEmpty) ? 'Title is required' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _personCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Person / Contact Name (optional)',
              ),
            ),
            const SizedBox(height: 14),
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_month_outlined),
                title: const Text('Event Date'),
                subtitle: Text(fmt.format(_eventDate)),
                trailing: FilledButton.tonal(
                  onPressed: _pickDate,
                  child: const Text('Choose'),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Include Origin / Birth Year'),
              subtitle: const Text(
                'Calculates upcoming age or anniversary milestone',
              ),
              value: _hasYear,
              onChanged: (val) => setState(() => _hasYear = val),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Repeats Annually'),
              subtitle: const Text('Syncs as yearly recurrence in Google Calendar'),
              value: _isRecurringAnnual,
              onChanged: (val) => setState(() => _isRecurringAnnual = val),
            ),
            const SizedBox(height: 12),
            Text(
              'Reminder Offsets',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                _offsetChip(7, '1 week before'),
                _offsetChip(1, '1 day before'),
                _offsetChip(0, 'Day of'),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesCtrl,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Notes / Gift Ideas (optional)',
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: _saving ? null : _submit,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_rounded),
              label: Text(_isEditing ? 'Save Changes' : 'Save Event'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _offsetChip(int days, String label) {
    final selected = _reminderOffsets.contains(days);
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (isSelected) {
        setState(() {
          if (isSelected) {
            _reminderOffsets.add(days);
          } else {
            _reminderOffsets.remove(days);
          }
        });
      },
    );
  }
}
