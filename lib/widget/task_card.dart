import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model/task_model.dart';
import 'package:provider/provider.dart';
import '../provider/task_provider.dart';

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({required this.task, super.key});


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);
    final now = DateTime.now();

    // Deadline logic
    String deadlineLabel = '';
    Color deadlineColor = Colors.grey;

    if (task.status == TaskStatus.completed) {
      deadlineLabel =
      'Completed: ${DateFormat('MMM d').format(task.startDate)}';
      deadlineColor = Colors.green;
    } else if (task.isOverdue) {
      final duration = now.difference(task.startDate);
      deadlineLabel =
      'Overdue - ${duration.inHours}h ${duration.inMinutes % 60}m';
      deadlineColor = Colors.red;
    } else if (task.isDueSoon) {
      deadlineLabel = 'Due Tomorrow';
      deadlineColor = Colors.orange;
    } else if (task.isDueIn2Days) {
      deadlineLabel = 'Due in 2 days';
      deadlineColor = Colors.deepOrange;
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left side: Task details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Task ID
                      Text(task.id,
                          style: TextStyle(
                            color: task.id.startsWith("Order")
                                ? Colors.indigo
                                : task.id.startsWith("Entity")
                                ? Colors.indigo
                                : Colors.indigo,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline
                          )),
                      const SizedBox(height: 4),
                      Text(task.description),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(task.assignee),
                          if (task.isHighPriority)
                            const Padding(
                              padding: EdgeInsets.only(left: 8.0),
                              child: Text("High Priority",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  )),
                            )
                        ],
                      ),
                    ],
                  ),
                ),

                // Right side: Overdue / Completed / Due date + Start date
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      deadlineLabel,
                      style: TextStyle(
                        color: deadlineColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: (task.status != TaskStatus.completed)
                          ? () async {
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: task.startDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) {
                          provider.updateStartDate(task, picked);
                        }
                      }
                          : null,
                      child: Row(
                        children: [
                          Text(
                            "${task.status == TaskStatus.notStarted
                                ? "Start:"
                                : "Started:"} ${DateFormat('MMM d').format(
                                task.startDate)}",
                            style: const TextStyle(color: Colors.grey),
                          ),
                          if (task.status == TaskStatus.notStarted)
                            const Padding(
                              padding: EdgeInsets.only(left: 4),
                              child: Icon(
                                  Icons.edit, size: 14, color: Colors.grey),
                            ),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Bottom: Action button
            Align(
              alignment: Alignment.centerRight,
              child: Builder(
                builder: (_) {
                  if (task.status == TaskStatus.notStarted) {
                    return TextButton(
                      onPressed: () => provider.startTask(task),
                      child: const Text("Start Task"),
                    );
                  } else if (task.status == TaskStatus.started) {
                    return TextButton(
                      onPressed: () => provider.completeTask(task),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.check, size: 18,color: Colors.green,), // ✅ Tick icon
                          SizedBox(width: 6),
                          Text("Mark as complete",
                          style: TextStyle(color:Colors.green)),
                        ],
                      ),
                    );

                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}