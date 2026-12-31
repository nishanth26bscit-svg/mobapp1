import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../services/saved_info_service.dart';

class SavedInfoScreen extends StatefulWidget {
  const SavedInfoScreen({super.key});

  @override
  State<SavedInfoScreen> createState() => _SavedInfoScreenState();
}

class _SavedInfoScreenState extends State<SavedInfoScreen> {
  final List<SavedBookmark> _bookmarks =
      List.of(SavedInfoService.defaultBookmarks);
  final List<CustomNote> _notes = List.of(SavedInfoService.defaultNotes);

  Future<void> _addBookmarkDialog() async {
    final titleController = TextEditingController();
    String source = 'Preparation Guide';
    const sources = [
      'Preparation Guide',
      'Food Safety',
      'Water Preparation',
      'First Aid',
      'Electrical Safety',
      'Backup Power',
    ];

    final added = await showDialog<SavedBookmark>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Bookmark Tip'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Tip or rule'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: source,
                decoration: const InputDecoration(labelText: 'Source guide'),
                items: sources
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => source = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final title = titleController.text.trim();
                if (title.isEmpty) return;
                Navigator.pop(
                  context,
                  SavedBookmark(
                    id: 'bm-${DateTime.now().millisecondsSinceEpoch}',
                    title: title,
                    sourceGuide: source,
                  ),
                );
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (added != null) {
      setState(() => _bookmarks.add(added));
    }
  }

  Future<void> _addNoteDialog() async {
    final titleController = TextEditingController();
    final bodyController = TextEditingController();

    final added = await showDialog<CustomNote>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create Custom Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: bodyController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Details'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final title = titleController.text.trim();
              final body = bodyController.text.trim();
              if (title.isEmpty) return;
              Navigator.pop(
                context,
                CustomNote(
                  id: 'note-${DateTime.now().millisecondsSinceEpoch}',
                  title: title,
                  body: body,
                ),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (added != null) {
      setState(() => _notes.add(added));
    }
  }

  Future<void> _exportJson() async {
    final jsonStr = SavedInfoService.exportJson(
      bookmarks: _bookmarks,
      notes: _notes,
    );
    await Clipboard.setData(ClipboardData(text: jsonStr));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('JSON backup copied to clipboard')),
    );
  }

  Future<void> _importJsonDialog() async {
    final controller = TextEditingController();
    final raw = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Import JSON Backup'),
        content: TextField(
          controller: controller,
          maxLines: 6,
          decoration: const InputDecoration(
            hintText: 'Paste exported JSON here...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Import'),
          ),
        ],
      ),
    );

    if (raw == null || raw.isEmpty) return;
    try {
      final parsed = SavedInfoService.importJson(raw);
      setState(() {
        _bookmarks
          ..clear()
          ..addAll(parsed.bookmarks);
        _notes
          ..clear()
          ..addAll(parsed.notes);
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('JSON backup imported')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid JSON backup format')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Save Information',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Bookmarks, custom notes & JSON backup',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _exportJson,
                  icon: const Icon(Icons.upload_outlined),
                  label: const Text('Export JSON'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _importJsonDialog,
                  icon: const Icon(Icons.download_outlined),
                  label: const Text('Import JSON'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Bookmarked Tips (${_bookmarks.length})',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton.icon(
                onPressed: _addBookmarkDialog,
                icon: const Icon(Icons.bookmark_add_outlined),
                label: const Text('Add'),
              ),
            ],
          ),
          ..._bookmarks.map(
            (bm) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: ListTile(
                leading: const Icon(Icons.bookmark_outline),
                title: Text(bm.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text('From ${bm.sourceGuide}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => setState(
                    () => _bookmarks.removeWhere((e) => e.id == bm.id),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Custom Notes (${_notes.length})',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton.icon(
                onPressed: _addNoteDialog,
                icon: const Icon(Icons.note_add_outlined),
                label: const Text('Add'),
              ),
            ],
          ),
          ..._notes.map(
            (note) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: ListTile(
                leading: const Icon(Icons.sticky_note_2_outlined),
                title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(note.body),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => setState(
                    () => _notes.removeWhere((e) => e.id == note.id),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
