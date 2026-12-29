import 'package:flutter/material.dart';
import 'services/task_service.dart';
import 'ui/screens/tasks/tasks_screen.dart';

void main() {
  // Create the TaskService here, and pass it to the TasksScreen
  final taskService = TaskService();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: TasksScreen(service: taskService), // Change with  TasksScreen
      ),
    ),
  );
}
