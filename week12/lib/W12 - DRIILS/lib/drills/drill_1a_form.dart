// Problem: red line. validateTitle must say "this value is OK"
//          when a title was typed.
// Fix:
//
// Hint: read the red line. A validator returns an error text, or null.
//       Does its return type allow null?

import 'package:flutter/material.dart';

class TitleForm extends StatelessWidget {
  const TitleForm({super.key});

  String? validateTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter a title';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      child: TextFormField(
        decoration: const InputDecoration(label: Text('Title')),
        validator: validateTitle,
      ),
    );
  }
}
