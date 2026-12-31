enum TaskPriority {
  high('High'),
  medium('Medium'),
  low('Low');

  const TaskPriority(this.label);
  final String label;
}

enum TaskStatusFilter {
  all('All'),
  pending('Pending'),
  done('Done');

  const TaskStatusFilter(this.label);
  final String label;
}

class PersonalTask {
  const PersonalTask({
    required this.id,
    required this.title,
    required this.category,
    required this.priority,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String category;
  final TaskPriority priority;
  final bool isDone;

  PersonalTask copyWith({bool? isDone}) {
    return PersonalTask(
      id: id,
      title: title,
      category: category,
      priority: priority,
      isDone: isDone ?? this.isDone,
    );
  }
}

class MyChecklistService {
  static const List<String> categories = [
    'All',
    'Power',
    'Water',
    'Medical',
    'Safety',
  ];

  static const List<PersonalTask> defaultTasks = [
    PersonalTask(
      id: 'pt-1',
      title: 'Charge 20,000 mAh power bank to 100%',
      category: 'Power',
      priority: TaskPriority.high,
    ),
    PersonalTask(
      id: 'pt-2',
      title: 'Rotate 6-month stored drinking water',
      category: 'Water',
      priority: TaskPriority.medium,
      isDone: true,
    ),
    PersonalTask(
      id: 'pt-3',
      title: 'Verify 7-day prescription supply',
      category: 'Medical',
      priority: TaskPriority.high,
    ),
    PersonalTask(
      id: 'pt-4',
      title: 'Test hallway motion-activated nightlights',
      category: 'Safety',
      priority: TaskPriority.low,
    ),
  ];

  static List<PersonalTask> filter({
    required List<PersonalTask> tasks,
    required String category,
    TaskPriority? priority,
    required TaskStatusFilter status,
  }) {
    return tasks.where((task) {
      if (category != 'All' && task.category != category) return false;
      if (priority != null && task.priority != priority) return false;
      if (status == TaskStatusFilter.pending && task.isDone) return false;
      if (status == TaskStatusFilter.done && !task.isDone) return false;
      return true;
    }).toList();
  }
}
