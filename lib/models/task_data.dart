import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'task.dart';

class TaskData extends ChangeNotifier {
  List<Task> tasks = [];

  final Box<Task> taskBox = Hive.box<Task>('tasksBox');

  TaskData() {
    tasks = taskBox.values.toList();
  }

  void addTask(String name,
      {String? description, DateTime? date, String? time}) {
    final task = Task(
      name: name,
      description: description,
      date: date,
      time: time,
    );
    taskBox.add(task);
    tasks = taskBox.values.toList();
    notifyListeners();
  }

  void updateTask(Task task) {
    task.doneChange();
    task.save();
    tasks = taskBox.values.toList();
    notifyListeners();
  }

  void deleteTask(Task task) {
    final key = task.key;
    taskBox.delete(key);
    tasks = taskBox.values.toList();
    notifyListeners();
  }

  void editTask(Task task, {String? name, String? description, DateTime? date, String? time}) {
    if (name != null) task.name = name;
    task.description = description ?? task.description;
    task.date = date ?? task.date;
    task.time = time ?? task.time;

    task.save();
    tasks = taskBox.values.toList();
    notifyListeners();
  }
}
