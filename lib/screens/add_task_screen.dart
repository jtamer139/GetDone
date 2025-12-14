import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_data.dart';
import '../models/task.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class AddTaskScreen extends StatefulWidget {
  final Task? task;
  const AddTaskScreen({super.key, this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String? taskName;
  String? taskDescription;
  DateTime selectedDate = DateTime.now();
  TimeOfDay? selectedTime;
  late final TextEditingController nameController;
  late final TextEditingController descController;
  bool get isEdit => widget.task != null;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    descController = TextEditingController();
    if (widget.task != null) {
      final t = widget.task!;
      taskName = t.name;
      taskDescription = t.description;
      selectedDate = t.date ?? DateTime.now();
      if (t.time != null && t.time!.isNotEmpty) {
        final parts = t.time!.split(':');
        if (parts.length >= 2) {
          selectedTime = TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
        }
      }
      nameController.text = t.name;
      descController.text = t.description ?? '';
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // خليت الـ Scaffold يتحرك مع الكيبورد
      backgroundColor: Colors.purple[100],
      appBar: AppBar(
        backgroundColor: Colors.purple[100],
        elevation: 0,
        centerTitle: true,
        title: Text(
          isEdit ? 'Edit Task' : 'Create Task',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 28),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TableCalendar(
                firstDay: DateTime.utc(2000, 1, 1),
                lastDay: DateTime.utc(2100, 12, 31),
                focusedDay: selectedDate,
                selectedDayPredicate: (day) {
                  return isSameDay(selectedDate, day);
                },
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    selectedDate = selectedDay;
                  });
                },
                calendarFormat: CalendarFormat.month,
                calendarStyle: CalendarStyle(
                  selectedDecoration: BoxDecoration(
                    color: Colors.purple,
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: Colors.purple[200],
                    shape: BoxShape.circle,
                  ),
                ),
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
              ),

              SizedBox(height: 15),

              Center(
                child: Text(
                  'Selected Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.purple[800],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 15),

              Center(
                child: TextButton.icon(
                  icon: Icon(Icons.access_time, color: Colors.purple),
                  label: Text(
                    selectedTime == null
                        ? 'Select Time'
                        : DateFormat('h:mm a')
                        .format(DateTime(0, 1, 1, selectedTime!.hour, selectedTime!.minute))
                        .toLowerCase(),
                    style: TextStyle(color: Colors.purple[800]),
                  ),
                  onPressed: () async {
                    TimeOfDay? time = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (time != null) {
                      setState(() {
                        selectedTime = time;
                      });
                    }
                  },
                ),
              ),

              SizedBox(height: 15),

              TextField(
                decoration: InputDecoration(
                  labelText: 'Task Name',
                  border: OutlineInputBorder(),
                ),
                controller: nameController,
                onChanged: (val) {
                  taskName = val;
                },
              ),
              SizedBox(height: 15),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                controller: descController,
                onChanged: (val) {
                  taskDescription = val;
                },
                maxLines: 2,
              ),

              SizedBox(height: 20),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    final nameVal = taskName ?? nameController.text;
                    final descVal = taskDescription ?? descController.text;
                    if (nameVal.isNotEmpty) {
                      final timeString = selectedTime != null
                          ? '${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}'
                          : null;
                      if (isEdit) {
                        Provider.of<TaskData>(context, listen: false).editTask(
                          widget.task!,
                          name: nameVal,
                          description: descVal,
                          date: selectedDate,
                          time: timeString,
                        );
                      } else {
                        Provider.of<TaskData>(context, listen: false).addTask(
                          nameVal,
                          description: descVal,
                          date: selectedDate,
                          time: timeString,
                        );
                      }
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[400],
                    padding: EdgeInsets.symmetric(vertical: 18, horizontal: 50),
                  ),
                  child: Text(
                    isEdit ? 'Save Changes' : 'Create',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
