// Problem: tap Add with an empty field: an empty row is added to the list.
//          Nothing must be added, and 'Enter a title' must show under the
//          field. With a title: it is added, and the error goes away.
//          There is no Form here: check the text yourself.
// Fix:
//
// Hint: the field already shows errorText (null = no error). In
//       onAddPressed, check the text first. When must errorText change?

import 'package:flutter/material.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final titleController = TextEditingController();
  final List<String> books = [];
  String? errorText;

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  void onAddPressed() {
    errorText = titleController.text.isEmpty ? 'Enter a title' : null;
    if (errorText != null) {
      setState(() {});
      return;
    }
    setState(() {
      books.add(titleController.text);
    });
    titleController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 2B: Controller')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                label: const Text('Title'),
                errorText: errorText,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: onAddPressed, child: const Text('Add')),
            for (String book in books) ListTile(title: Text(book)),
          ],
        ),
      ),
    );
  }
}
