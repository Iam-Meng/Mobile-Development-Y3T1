// TasksScreen
import 'package:flutter/material.dart';
import '../../../models/task.dart';
import '../../../services/task_service.dart';
import '../../widgets/chips/duration_chip.dart';
import '../../screens/task_form/task_form_screen.dart';

class TasksScreen extends StatefulWidget {
  final TaskService service;

  const TasksScreen({super.key, required this.service});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<Task> get tasks => widget.service.tasks;
  int get totalDuration =>
      tasks.fold<int>(0, (total, task) => total + task.durationInHours);

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    if (totalDuration > 20) {
      backgroundColor = Colors.red;
    } else if (totalDuration > 10) {
      backgroundColor = Colors.orange;
    } else {
      backgroundColor = Colors.green;
    }
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('Tasks App', style: TextStyle(color: Colors.white)),
            SizedBox(width: 8),
            Chip(
              label: Text('$totalDuration H'),
              backgroundColor: backgroundColor,
              labelStyle: const TextStyle(color: Colors.black),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
              side: BorderSide.none,
            ),
          ],
        ),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];

          return Card(
            color: Colors.grey.shade200,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(task.title, style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: task.members.map((member) {
                            return CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.blue,
                              backgroundImage: AssetImage(member.imagePath),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  DurationChip(duration: task.durationInHours),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TaskFormScreen(service: widget.service),
            ),
          );
          if (!mounted) return;
          setState(() {});
        },
        shape: CircleBorder(),
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white,),
      ),
    );
  }
}
