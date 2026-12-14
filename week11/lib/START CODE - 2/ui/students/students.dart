import 'package:flutter/material.dart';

import 'student/student_details.dart';

class Students extends StatelessWidget {
  Students({super.key});

  final List<String> students = ['Ronan', 'Namkea', 'Vichey'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classrooms')),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];

          return ListTile(
            leading: const Icon(Icons.class_),
            title: Text(student),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Go to the  StudentDetails

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StudentDetails(studentId: student),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
