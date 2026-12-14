import 'package:flutter/material.dart';

class ClassroomTests extends StatelessWidget {
  const ClassroomTests({super.key, required this.classroomId});

  final String classroomId;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue[200],
      child: Center(
        child: Text("List of tests for classroom $classroomId"),
      ),
    );
  }
}
