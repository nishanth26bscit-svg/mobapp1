import 'package:material_ui/material_ui.dart';

import '../services/my_checklist_service.dart';

class MyChecklistScreen extends StatefulWidget {
  const MyChecklistScreen({super.key});

  @override
  State<MyChecklistScreen> createState() => _MyChecklistScreenState();
}

class _MyChecklistScreenState extends State<MyChecklistScreen> {
  final List<PersonalTask> _tasks = List.of(MyChecklistService.defaultTasks);
  String _selectedCategory = 'All';
  TaskPriority? _selectedPriority;
  TaskStatusFilter _selectedStatus = TaskStatusFilter.all;

  void _toggleTask(String id) {
    setState(() {
      final idx = _tasks.indexWhere((t) => t.id == id);
      if (idx != -1) {
        _tasks[idx] = _tasks[idx].copyWith(isDone: !_tasks[idx].isDone);
      }
    });
  }

  Future<void> _showAddTaskDialog() async {
    final titleController = TextEditingController();
    String category = 'Power';
    TaskPriority priority = TaskPriority.medium;

    final added = await showDialog<PersonalTask>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Personal Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Task title',
                  hintText: 'e.g. Check generator fuel',
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: MyChecklistService.categories
                    .where((c) => c != 'All')
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => category = v);
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<TaskPriority>(
                initialValue: priority,
                decoration: const InputDecoration(labelText: 'Priority'),
                items: TaskPriority.values
                    .map((p) => DropdownMenuItem(value: p, child: Text(p.label)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => priority = v);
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
                  PersonalTask(
                    id: 'pt-${DateTime.now().millisecondsSinceEpoch}',
                    title: title,
                    category: category,
                    priority: priority,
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
      setState(() => _tasks.add(added));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final filtered = MyChecklistService.filter(
      tasks: _tasks,
      category: _selectedCategory,
      priority: _selectedPriority,
      status: _selectedStatus,
    );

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
                      'My Checklist',
                      style: textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Personal tasks with category, priority & status filters',
                      style: textTheme.bodyMedium
                          ?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _showAddTaskDialog,
                icon: const Icon(Icons.add),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Category filter
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: MyChecklistService.categories
                .map(
                  (c) => ChoiceChip(
                    label: Text(c),
                    selected: _selectedCategory == c,
                    onSelected: (_) => setState(() => _selectedCategory = c),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 10),

          // Priority & Status filters
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...TaskPriority.values.map(
                (p) => FilterChip(
                  label: Text('Priority: ${p.label}'),
                  selected: _selectedPriority == p,
                  onSelected: (_) => setState(() {
                    _selectedPriority = _selectedPriority == p ? null : p;
                  }),
                ),
              ),
              ...TaskStatusFilter.values.map(
                (s) => ChoiceChip(
                  label: Text(s.label),
                  selected: _selectedStatus == s,
                  onSelected: (_) => setState(() => _selectedStatus = s),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          if (filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text(
                  'No tasks match the selected filters',
                  style: textTheme.bodyMedium
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
            )
          else
            ...filtered.map(
              (task) => Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: task.isDone ? colors.primary : colors.outlineVariant,
                  ),
                ),
                child: CheckboxListTile(
                  value: task.isDone,
                  onChanged: (_) => _toggleTask(task.id),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    task.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      decoration:
                          task.isDone ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text('${task.category} • ${task.priority.label} priority'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
