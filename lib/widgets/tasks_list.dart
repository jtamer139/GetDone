import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_data.dart';
import 'task_tile.dart';

class TasksList extends StatelessWidget {
  const TasksList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskData>(
      builder: (context, taskData, child) {
        final tasks = taskData.tasks.toList()
          ..sort((a, b) {
            final dateA = a.date ?? DateTime(2100);
            final dateB = b.date ?? DateTime(2100);
            if (dateA.compareTo(dateB) != 0) return dateA.compareTo(dateB);
            final timeA = a.time != null ? _timeToDateTime(a.time!) : DateTime(2100);
            final timeB = b.time != null ? _timeToDateTime(b.time!) : DateTime(2100);
            return timeA.compareTo(timeB);
          });

        return ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return TaskTile(
              task: task,
              checkboxChange: (val) => taskData.updateTask(task),
              onDelete: () => taskData.deleteTask(task), // ✅ هنا بدل listTileDelete
            );
          },
        );
      },
    );
  }

  DateTime _timeToDateTime(String time24) {
    final parts = time24.split(':');
    return DateTime(0, 0, 0, int.parse(parts[0]), int.parse(parts[1]));
  }
}
