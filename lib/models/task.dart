import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  bool isDone;

  @HiveField(2)
  DateTime? date;
  @HiveField(3)
  String? time;

  @HiveField(4)
  String? description;

  Task({
    required this.name,
    this.isDone = false,
    this.date,
    this.time,
    this.description,
  });

  void doneChange() {
    isDone = !isDone;
  }


  String dateString() {
    if (date == null) return '';
    return '${date!.day.toString().padLeft(2,'0')}/${date!.month.toString().padLeft(2,'0')}/${date!.year}';
  }

  String time12() {
    if (time == null || time!.isEmpty) return '';
    final parts = time!.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    final dt = DateTime(0, 1, 1, hour, minute);
    return DateFormat('h:mm a').format(dt).toLowerCase();
  }
}
