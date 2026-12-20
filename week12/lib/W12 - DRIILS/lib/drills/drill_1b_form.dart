// Problem: tap Save with both fields empty: "Saved!" shows, and there is
//          no error.
//          Both fields must show their error, and "Saved!" must show
//          only when both fields are correct.
// Fix:
//
// Hint: there are 2 bugs. Who asks the Form to check its fields?
//       Then: is each validator connected to its field?

import 'package:flutter/material.dart';

class ContactFormScreen extends StatefulWidget {
  const ContactFormScreen({super.key});

  @override
  State<ContactFormScreen> createState() => _ContactFormScreenState();
}

class _ContactFormScreenState extends State<ContactFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String message = '';

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter a name';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || !value.contains('@')) {
      return 'Email: @ is missing';
    }
    return null;
  }

  void onSavePressed() {
    if (_formKey.currentState!.validate()) {
      return setState(() {
        message = 'Saved!';
      });
    } else {
      setState(() {
        message = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 1B: Form')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(label: Text('Name')),
                validator: validateName,
              ),
              TextFormField(
                decoration: const InputDecoration(label: Text('Email')),
                validator: validateEmail,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: onSavePressed,
                child: const Text('Save'),
              ),
              if (message.isNotEmpty) Text(message),
            ],
          ),
        ),
      ),
    );
  }
}
