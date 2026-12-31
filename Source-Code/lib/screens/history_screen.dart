import 'package:material_ui/material_ui.dart';

import '../services/my_record_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final List<JournalRecord> _records =
      List.of(MyRecordService.defaultRecords);
  RecordCategory? _selectedCategory;

  Future<void> _showAddRecordDialog() async {
    final titleController = TextEditingController();
    final detailController = TextEditingController();
    RecordCategory category = RecordCategory.preparation;

    final added = await showDialog<JournalRecord>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Journal Record'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<RecordCategory>(
                initialValue: category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: RecordCategory.values
                    .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => category = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: detailController,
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
                final detail = detailController.text.trim();
                if (title.isEmpty) return;
                final now = DateTime.now();
                final dateLabel =
                    '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
                Navigator.pop(
                  context,
                  JournalRecord(
                    id: 'rec-${now.millisecondsSinceEpoch}',
                    title: title,
                    detail: detail,
                    dateLabel: dateLabel,
                    category: category,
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
      setState(() => _records.insert(0, added));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final filtered = _selectedCategory == null
        ? _records
        : _records.where((r) => r.category == _selectedCategory).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Record',
                      style: textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Preparation decisions, outage logs, maintenance & lessons',
                      style: textTheme.bodyMedium
                          ?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _showAddRecordDialog,
                icon: const Icon(Icons.add),
                label: const Text('Log'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: _selectedCategory == null,
                onSelected: (_) => setState(() => _selectedCategory = null),
              ),
              ...RecordCategory.values.map(
                (c) => ChoiceChip(
                  label: Text(c.label),
                  selected: _selectedCategory == c,
                  onSelected: (_) => setState(() {
                    _selectedCategory = _selectedCategory == c ? null : c;
                  }),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...filtered.map(
            (record) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Chip(
                          label: Text(record.category.label),
                          visualDensity: VisualDensity.compact,
                        ),
                        Text(
                          record.dateLabel,
                          style: textTheme.labelSmall
                              ?.copyWith(color: colors.onSurfaceVariant),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      record.title,
                      style: textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(record.detail, style: textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
