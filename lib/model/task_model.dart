enum TaskStatus { notStarted, started, completed }

class Task {
  final String id;
  final String title;
  final String description;
  final String assignee;
  final bool isHighPriority;
  TaskStatus status;
  DateTime startDate;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.assignee,
    required this.isHighPriority,
    required this.status,
    required this.startDate,
  });

  bool get isOverdue => status != TaskStatus.completed && startDate.isBefore(DateTime.now());
  bool get isDueSoon => startDate.difference(DateTime.now()).inDays == 1;
  bool get isDueIn2Days => startDate.difference(DateTime.now()).inDays == 2;
}
