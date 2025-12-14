import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_data.dart';
import '../widgets/task_tile.dart';
import 'add_task_screen.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[200],
      body: Container(
        padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Center(
                  child: Text(
                    'Your Tasks',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    '${Provider.of<TaskData>(context).tasks.length} Tasks',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),


            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: Column(
                  children: [

                    Expanded(
                      child: Consumer<TaskData>(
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
                                onDelete: () => taskData.deleteTask(task),
                              );
                            },
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 16),


                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddTaskScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple[400],
                        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Add New',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  DateTime _timeToDateTime(String time24) {
    final parts = time24.split(':');
    return DateTime(0, 0, 0, int.parse(parts[0]), int.parse(parts[1]));
  }
}
