import 'package:material_ui/material_ui.dart';

import '../services/emergency_kit_service.dart';

class EmergencyKitScreen extends StatefulWidget {
  const EmergencyKitScreen({super.key});

  @override
  State<EmergencyKitScreen> createState() => _EmergencyKitScreenState();
}

class _EmergencyKitScreenState extends State<EmergencyKitScreen> {
  final List<EmergencyKitItem> _items = List.of(EmergencyKitService.defaultItems);
  final Set<String> _checkedIds = {};

  void _toggleItem(String id) {
    setState(() {
      if (_checkedIds.contains(id)) {
        _checkedIds.remove(id);
      } else {
        _checkedIds.add(id);
      }
    });
  }

  Future<void> _showAddCustomItemDialog() async {
    final nameController = TextEditingController();
    String selectedCategory = 'Custom';
    final categories = [
      'Custom',
      'Water & Food',
      'Lighting & Power',
      'Medical & Hygiene',
      'Tools & Safety',
      'Documents & Comms',
    ];

    final added = await showDialog<EmergencyKitItem>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Custom Kit Item'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Item name',
                  hintText: 'e.g. Pet food (3-day supply)',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setDialogState(() => selectedCategory = value);
                  }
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
                final name = nameController.text.trim();
                if (name.isEmpty) return;
                Navigator.pop(
                  context,
                  EmergencyKitItem(
                    id: 'custom-${DateTime.now().millisecondsSinceEpoch}',
                    name: name,
                    category: selectedCategory,
                    isCustom: true,
                  ),
                );
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    if (added != null) {
      setState(() => _items.add(added));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final total = _items.length;
    final completed = _checkedIds.length;
    final progress = total == 0 ? 0.0 : completed / total;

    final grouped = <String, List<EmergencyKitItem>>{};
    for (final item in _items) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }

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
                      'Emergency Kit',
                      style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '26-item categorized checklist + custom items',
                      style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _showAddCustomItemDialog,
                icon: const Icon(Icons.add),
                label: const Text('Custom'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Progress bar card
          Card(
            elevation: 0,
            color: colors.primaryContainer.withValues(alpha: 0.45),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Kit Readiness',
                        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '$completed / $total packed',
                        style: textTheme.titleSmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(value: progress, minHeight: 8),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Categorized checklist
          ...grouped.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${entry.key} (${entry.value.length})',
                    style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  ...entry.value.map((item) {
                    final checked = _checkedIds.contains(item.id);
                    return Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: checked ? colors.primary : colors.outlineVariant,
                        ),
                      ),
                      child: CheckboxListTile(
                        value: checked,
                        onChanged: (_) => _toggleItem(item.id),
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          item.name,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            decoration:
                                checked ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        secondary: item.isCustom
                            ? IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () {
                                  setState(() {
                                    _items.removeWhere((e) => e.id == item.id);
                                    _checkedIds.remove(item.id);
                                  });
                                },
                              )
                            : null,
                      ),
                    );
                  }),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
