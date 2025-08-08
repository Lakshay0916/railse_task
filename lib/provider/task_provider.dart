import 'package:flutter/material.dart';

import '../model/task_model.dart';


class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [
    Task(
      id: 'Order-1043',
      title: 'Arrange Pickup',
      description: 'Arrange Pickup',
      assignee: 'Sandhya',
      isHighPriority: true,
      status: TaskStatus.started,
      startDate: DateTime.now().subtract(Duration(hours: 10, minutes: 5)),
    ),
    Task(
      id: 'Entity-2559',
      title: 'Adhoc Task',
      description: 'Adhoc Task',
      assignee: 'Arman',
      isHighPriority: false,
      status: TaskStatus.started,
      startDate: DateTime.now().subtract(Duration(hours: 16, minutes: 4)),
    ),
    Task(
      id: 'Order-1020',
      title: 'Collect Payment',
      description: 'Collect Payment',
      assignee: 'Sandhya',
      isHighPriority: true,
      status: TaskStatus.started,
      startDate: DateTime.now().subtract(Duration(hours: 17, minutes: 2)),
    ),
    Task(
      id: 'Order-194',
      title: 'Arrange Delivery',
      description: 'Arrange Delivery',
      assignee: 'Prashant',
      isHighPriority: false,
      status: TaskStatus.completed,
      startDate: DateTime(2025, 8, 20),
    ),
    Task(
      id: 'Enquiry-3563',
      title: 'Convert Enquiry',
      description: 'Convert Enquiry',
      assignee: 'Prashant',
      isHighPriority: false,
      status: TaskStatus.notStarted,
      startDate: DateTime(2025, 8, 28),
    ),
    Task(
      id: 'Order-176',
      title: 'Arrange Pickup',
      description: 'Arrange Pickup',
      assignee: 'Prashant',
      isHighPriority: true,
      status: TaskStatus.notStarted,
      startDate: DateTime(2025, 9, 1),
    ),
  ];

  List<Task> get tasks => _tasks;

  void startTask(Task task) {
    task.status = TaskStatus.started;
    notifyListeners();
  }

  void completeTask(Task task) {
    task.status = TaskStatus.completed;
    notifyListeners();
  }

  void updateStartDate(Task task, DateTime newDate) {
    task.startDate = newDate;
    notifyListeners();
  }
}
