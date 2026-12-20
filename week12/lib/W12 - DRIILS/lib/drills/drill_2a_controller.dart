// Problem: red line. Save must print "Enter a title" when the field
//          is empty.
// Fix:
//
// Hint: the controller is not the text. Which property of the controller
//       gives the text typed in the field?

import 'package:flutter/material.dart';

class TitleInput extends StatefulWidget {
  const TitleInput({super.key});

  @override
  State<TitleInput> createState() => _TitleInputState();
}

class _TitleInputState extends State<TitleInput> {
  final titleController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  void onSavePressed() {
    if (titleController.text.isEmpty) {
      print('Enter a title');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: titleController),
        ElevatedButton(onPressed: onSavePressed, child: const Text('Save')),
      ],
    );
  }
}
