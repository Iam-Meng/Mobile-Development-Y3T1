// Problem: type Dune, letter by letter: the list gets D, Du, Dun, Dune.
//          Only the full title must be added, when you press Enter.
//          After Enter, the field must be empty again.
// Fix:
//
// Hint 1: onChanged runs at every letter you type.
// Hint 2: which TextField callback runs only once, when you press Enter?
//         Who can empty the field?

import 'package:flutter/material.dart';

class QuickAddScreen extends StatefulWidget {
  const QuickAddScreen({super.key});

  @override
  State<QuickAddScreen> createState() => _QuickAddScreenState();
}

class _QuickAddScreenState extends State<QuickAddScreen> {
  final titleController = TextEditingController();
  final List<String> books = [];

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 8B: Text field')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration:
                  const InputDecoration(label: Text('Title, then Enter')),
              onSubmitted: (text) {
                setState(() {
                  books.add(text);
                  titleController.clear();
                });
              },
            ),
            const SizedBox(height: 20),
            for (String book in books) Text(book),
          ],
        ),
      ),
    );
  }
}
