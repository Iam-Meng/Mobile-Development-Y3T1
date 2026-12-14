import 'package:flutter/material.dart';
import 'student/student_details.dart';

class Students extends StatelessWidget {
  Students({super.key});

  final List<String> students = [
    'Phal Sambathoudom',
    'Ly Sophearak',
    'Seng Namkea',
    'Long Sotheara',
    'Thai Chansothymon',
    'Din Norakvannada',
    'Kim Sambath',
  ];

  @override
  Widget build(BuildContext context) {
    // TODO : Following the classrooms code, complete the screens and navigation for the students
    // Use the Navigator push() and pop() approach

    return Scaffold(
      appBar: AppBar(title: const Text('Students')),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];

          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(student),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      StudentDetails(studentId: student),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
