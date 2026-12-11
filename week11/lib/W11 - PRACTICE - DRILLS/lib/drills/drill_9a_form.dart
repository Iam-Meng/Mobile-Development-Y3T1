// Problem: tap Save with both fields empty: only Title shows an error,
//          Author doesn't.
//          Then fill both fields correctly and tap Save: Title stays red,
//          and "Saved!" never shows.
// Fix:
//
// Hint 1: validate() only checks the fields that are inside the Form.
// Hint 2: a validator says "this value is OK" by returning... what?
//         (W11 slides: Form validation in 5 steps, step 3)

import 'package:flutter/material.dart';

class BookFormScreen extends StatefulWidget {
  const BookFormScreen({super.key});

  @override
  State<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends State<BookFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String message = '';

  String? validateTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter a title';
    }
    return null;
  }

  String? validateAuthor(String? value) {
    if (value == null || value.length < 3) {
      return 'Author: 3 letters min';
    }
    return null;
  }

  void onSavePressed() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        message = 'Saved!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 9A: Form')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(label: Text('Title')),
                    validator: validateTitle,
                  ),
                  TextFormField(
                    decoration: const InputDecoration(label: Text('Author')),
                    validator: validateAuthor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: onSavePressed, child: const Text('Save')),
            if (message.isNotEmpty) Text(message),
          ],
        ),
      ),
    );
  }
}
