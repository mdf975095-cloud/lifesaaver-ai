class Task {
  final String title;
  final String description;
  final DateTime deadline;
  final String priority;

  bool completed;

  Task({
    required this.title,
    required this.description,
    required this.deadline,
    required this.priority,
    this.completed = false,
  });
}