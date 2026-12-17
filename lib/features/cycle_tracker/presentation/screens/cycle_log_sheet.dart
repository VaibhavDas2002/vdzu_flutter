import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/extensions/context_extensions.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/core/widgets/confirmation_dialog.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_log.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';
import 'package:vdzu/features/cycle_tracker/presentation/providers/cycle_providers.dart';

/// Bottom sheet for creating, editing, or deleting a period log entry.
class CycleLogSheet extends ConsumerStatefulWidget {
  const CycleLogSheet({
    super.key,
    required this.profile,
    required this.initialStartDate,
    this.existingLog,
  });

  final CycleProfile profile;
  final DateTime initialStartDate;
  final CycleLog? existingLog;

  @override
  ConsumerState<CycleLogSheet> createState() => _CycleLogSheetState();
}

class _CycleLogSheetState extends ConsumerState<CycleLogSheet> {
  late DateTime _startDate;
  DateTime? _endDate;
  late FlowIntensity _flow;
  late Set<String> _selectedSymptoms;
  late String _mood;
  late final TextEditingController _notesCtrl;
  bool _saving = false;

  bool get _isEditing => widget.existingLog != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingLog;
    _startDate = (existing?.startDate ?? widget.initialStartDate).dateOnly;
    _endDate = existing?.endDate?.dateOnly;
    _flow = existing?.flowIntensity ?? FlowIntensity.medium;
    _selectedSymptoms = {...?existing?.symptoms};
    _mood = existing?.mood ?? AppConstants.commonCycleMoods.first;
    _notesCtrl = TextEditingController(text: existing?.notes ?? '');
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isEnd}) async {
    final initial = isEnd ? (_endDate ?? _startDate) : _startDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked == null) return;
    setState(() {
      if (isEnd) {
        _endDate = picked.dateOnly;
      } else {
        _startDate = picked.dateOnly;
        if (_endDate != null && _endDate!.isBefore(_startDate)) {
          _endDate = null;
        }
      }
    });
  }

  Future<void> _save() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    setState(() => _saving = true);
    try {
      await ref.read(cycleRepositoryProvider).upsertLog(
        user.uid,
        widget.profile.id,
        existingId: widget.existingLog?.id,
        startDate: _startDate,
        endDate: _endDate,
        flowIntensity: _flow,
        symptoms: _selectedSymptoms.toList(),
        mood: _mood,
        notes: _notesCtrl.text,
        createdAt: widget.existingLog?.createdAt,
      );
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (err) {
      if (!mounted) return;
      context.showSnackBar(err.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final user = ref.read(currentUserProvider);
    final existing = widget.existingLog;
    if (user == null || existing == null) return;

    final confirmed = await showConfirmationDialog(
      context,
      title: 'Delete cycle log?',
      message: 'This removes the logged period entry permanently.',
      confirmLabel: 'Delete',
      isDestructive: true,
    );
    if (!confirmed) return;

    setState(() => _saving = true);
    try {
      await ref
          .read(cycleRepositoryProvider)
          .deleteLog(user.uid, widget.profile.id, existing.id);
      if (!mounted) return;
      Navigator.of(context).pop();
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
    final fmt = DateFormat('EEE, MMM d, y');
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _isEditing
                        ? 'Edit Period Log • ${widget.profile.name}'
                        : 'Log Period • ${widget.profile.name}',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (_isEditing)
                  IconButton(
                    tooltip: 'Delete log',
                    onPressed: _saving ? null : _delete,
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      color: theme.colorScheme.error,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(isEnd: false),
                    icon: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text('Start: ${fmt.format(_startDate)}'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(isEnd: true),
                    icon: const Icon(Icons.event_available_outlined, size: 18),
                    label: Text(
                      _endDate != null
                          ? 'End: ${fmt.format(_endDate!)}'
                          : 'End: Ongoing',
                    ),
                  ),
                ),
              ],
            ),
            if (_endDate != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => setState(() => _endDate = null),
                  child: const Text('Clear end date'),
                ),
              ),
            const SizedBox(height: 14),
            Text(
              'Flow Intensity',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<FlowIntensity>(
              segments: [
                for (final flow in FlowIntensity.values)
                  ButtonSegment(value: flow, label: Text(flow.label)),
              ],
              selected: {_flow},
              onSelectionChanged: (sel) => setState(() => _flow = sel.first),
            ),
            const SizedBox(height: 16),
            Text(
              'Symptoms',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final symptom in AppConstants.commonCycleSymptoms)
                  FilterChip(
                    label: Text(symptom),
                    selected: _selectedSymptoms.contains(symptom),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedSymptoms.add(symptom);
                        } else {
                          _selectedSymptoms.remove(symptom);
                        }
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Mood',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final mood in AppConstants.commonCycleMoods)
                  ChoiceChip(
                    label: Text(mood),
                    selected: _mood == mood,
                    onSelected: (_) => setState(() => _mood = mood),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _notesCtrl,
              maxLines: 2,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
                hintText: 'Any extra context or observations...',
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check_rounded),
              label: Text(_isEditing ? 'Update Log' : 'Save Log'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
