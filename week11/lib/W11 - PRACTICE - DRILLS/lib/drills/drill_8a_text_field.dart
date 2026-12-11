// Problem: type a title: each letter you type disappears.
//          Clear must still empty the field.
// Fix:
//
// Hint 1: setState runs build() again. When does this controller
//         get made?
// Hint 2: where should the controller live, so it is made only once?
//         And who throws it away when the screen is closed?

import 'package:flutter/material.dart';

class TitleFieldScreen extends StatefulWidget {
  const TitleFieldScreen({super.key});

  @override
  State<TitleFieldScreen> createState() => _TitleFieldScreenState();
}

class _TitleFieldScreenState extends State<TitleFieldScreen> {
  int length = 0;
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 8A: Text field')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(label: Text('Title')),
              onChanged: (text) {
                setState(() {
                  length++;
                });
              },
            ),
            Text('Letters: $length'),
            TextButton(
              onPressed: () {
                controller.clear();
                setState(() {
                  length = 0;
                });
              },
              child: const Text('Clear'),
            ),
          ],
        ),
      ),
    );
  }
}
