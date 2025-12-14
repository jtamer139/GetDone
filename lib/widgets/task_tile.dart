import 'package:flutter/material.dart';
import '../models/task.dart';
import '../screens/add_task_screen.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final void Function(bool?) checkboxChange;
  final VoidCallback onDelete;

  const TaskTile({super.key, 
    required this.task,
    required this.checkboxChange,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: task.isDone ? Colors.purple[300] : Colors.purple[50], // مثال للون عند الانتهاء
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Checkbox(
            value: task.isDone,
            onChanged: checkboxChange,
            activeColor: Colors.purple,
          ),

          SizedBox(width: 12),


          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                if (task.date != null && task.time != null)
                  Text(
                    '${task.dateString()} - ${task.time12()}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[700],
                    ),
                  ),

                SizedBox(height: 4),


                Text(
                  task.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 2),


                if (task.description != null && task.description!.isNotEmpty)
                  Text(
                    task.description!,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.edit, color: Colors.purple),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddTaskScreen(task: task),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.delete, color: Colors.red),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
