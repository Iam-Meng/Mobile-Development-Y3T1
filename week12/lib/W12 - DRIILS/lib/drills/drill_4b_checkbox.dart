// Problem: 1. Tap "I am 18 or older": the other box gets ticked.
//          2. Type a name, leave a box empty, tap Sign up: "Welcome!"
//             shows. It must show 'Check the 2 boxes' instead.
//             "Welcome!" only when the name is OK and both boxes are ticked.
// Fix:
//
// Hint 1: each box has its own variable. Compare the 2 onChanged.
// Hint 2: validate() only checks the TextFormField, not the boxes. Once
//         it is true, check the 2 bools yourself. "This AND that" is &&.

import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  bool acceptsRules = false;
  bool isAdult = false;
  String message = '';

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter a name';
    }
    return null;
  }

  void onSignUpPressed() {
    if (_formKey.currentState!.validate()) {
      if (acceptsRules && isAdult) {
        setState(() {
          message = 'Welcome!';
        });
      } else {
        setState(() {
          message = 'Check the 2 boxes';
        });
      }
    } else {
      setState(() {
        message = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 4B: Checkbox')),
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
              CheckboxListTile(
                title: const Text('I accept the rules'),
                value: acceptsRules,
                onChanged: (value) {
                  setState(() {
                    acceptsRules = value!;
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('I am 18 or older'),
                value: isAdult,
                onChanged: (value) {
                  setState(() {
                    isAdult = value!;
                  });
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: onSignUpPressed,
                child: const Text('Sign up'),
              ),
              if (message.isNotEmpty) Text(message),
            ],
          ),
        ),
      ),
    );
  }
}
