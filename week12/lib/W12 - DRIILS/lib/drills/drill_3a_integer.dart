// Problem: red line. Send the number of pages to the parent, as an int.
//          (Here, we suppose that the user types only digits.)
// Fix:
//
// Hint: .text is always a String, even when you type 250. Which method
//       of int turns a String into an int?

import 'package:flutter/material.dart';

class PagesInput extends StatefulWidget {
  const PagesInput({super.key, required this.onSave});

  final void Function(int pages) onSave;

  @override
  State<PagesInput> createState() => _PagesInputState();
}

class _PagesInputState extends State<PagesInput> {
  final pagesController = TextEditingController();

  @override
  void dispose() {
    pagesController.dispose();
    super.dispose();
  }

  void onSavePressed() {
    widget.onSave(pagesController.text.isEmpty ? 0 : int.parse(pagesController.text));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: pagesController),
        ElevatedButton(onPressed: onSavePressed, child: const Text('Save')),
      ],
    );
  }
}
