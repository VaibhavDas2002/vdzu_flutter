import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/extensions/context_extensions.dart';
import 'package:vdzu/features/events/domain/models/calendar_sync_result.dart';
import 'package:vdzu/features/events/presentation/providers/events_providers.dart';

/// Allows selectively importing unmatched Google Calendar events into VDZU.
class CalendarImportSheet extends ConsumerStatefulWidget {
  const CalendarImportSheet({super.key, required this.candidates});

  final List<CalendarImportCandidate> candidates;

  @override
  ConsumerState<CalendarImportSheet> createState() =>
      _CalendarImportSheetState();
}

class _CalendarImportSheetState extends ConsumerState<CalendarImportSheet> {
  late final Set<String> _selectedIds;
  bool _importing = false;

  @override
  void initState() {
    super.initState();
    _selectedIds = {
      for (final c in widget.candidates)
        if (c.isRecurringAnnual || c.suggestedType.name != 'custom')
          c.googleEventId,
    };
  }

  Future<void> _importSelected() async {
    final chosen = widget.candidates
        .where((c) => _selectedIds.contains(c.googleEventId))
        .toList();
    if (chosen.isEmpty) {
      Navigator.of(context).pop();
      return;
    }

    setState(() => _importing = true);
    try {
      final count = await ref
          .read(calendarSyncControllerProvider.notifier)
          .importCandidates(chosen);
      if (!mounted) return;
      Navigator.of(context).pop();
      context.showSnackBar('Imported $count event(s) from Google Calendar.');
    } catch (err) {
      if (!mounted) return;
      context.showSnackBar(err.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fmt = DateFormat('MMM d, y');

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.45,
      maxChildSize: 0.92,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Import from Google Calendar',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${widget.candidates.length} unlinked event(s) found',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        if (_selectedIds.length == widget.candidates.length) {
                          _selectedIds.clear();
                        } else {
                          _selectedIds.addAll(
                            widget.candidates.map((c) => c.googleEventId),
                          );
                        }
                      });
                    },
                    child: Text(
                      _selectedIds.length == widget.candidates.length
                          ? 'Deselect All'
                          : 'Select All',
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: widget.candidates.length,
                itemBuilder: (context, index) {
                  final candidate = widget.candidates[index];
                  final checked = _selectedIds.contains(candidate.googleEventId);
                  return CheckboxListTile(
                    value: checked,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          _selectedIds.add(candidate.googleEventId);
                        } else {
                          _selectedIds.remove(candidate.googleEventId);
                        }
                      });
                    },
                    title: Text(
                      candidate.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      '${fmt.format(candidate.eventDate)} • ${candidate.suggestedType.label}${candidate.isRecurringAnnual ? ' • Annual' : ''}',
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton.icon(
                onPressed: _importing ? null : _importSelected,
                icon: _importing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.download_rounded),
                label: Text('Import (${_selectedIds.length})'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
