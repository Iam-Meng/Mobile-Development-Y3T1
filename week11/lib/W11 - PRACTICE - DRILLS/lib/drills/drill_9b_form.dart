// Problem: type abc in B and tap Check: B shows no error.
//          Then type A = 3 and B = 10 and tap Check: "OK!" shows,
//          but A must be greater than B.
//          Complete the 2 TODOs:
//          - B must show 'Enter a number' when it is not a number.
//          - A must show 'A must be greater than B' when A <= B.
// Fix:
//
// Hint 1: validateA already checks that A is a number. Do the same in
//         validateB.
// Hint 2: a validator only receives its own value. To read B inside
//         validateA, use bController.text. double.tryParse turns a
//         String into a number (or null if it is not a number).

import 'package:flutter/material.dart';

class NumbersFormScreen extends StatefulWidget {
  const NumbersFormScreen({super.key});

  @override
  State<NumbersFormScreen> createState() => _NumbersFormScreenState();
}

class _NumbersFormScreenState extends State<NumbersFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final aController = TextEditingController();
  final bController = TextEditingController();
  String message = '';

  @override
  void dispose() {
    aController.dispose();
    bController.dispose();
    super.dispose();
  }

  String? validateA(String? value) {
    final double? a = double.tryParse(value ?? '');
    if (a == null) {
      return 'Enter a number';
    }

    // TODO 2: if A is not greater than B, return 'A must be greater than B'

    return null;
  }

  String? validateB(String? value) {
    // TODO 1: if B is not a number, return 'Enter a number'

    return null;
  }

  void onCheckPressed() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        message = 'OK!';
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
      appBar: AppBar(title: const Text('Drill 9B: Form with numbers')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: aController,
                decoration: const InputDecoration(label: Text('A')),
                validator: validateA,
              ),
              TextFormField(
                controller: bController,
                decoration: const InputDecoration(label: Text('B')),
                validator: validateB,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: onCheckPressed,
                child: const Text('Check'),
              ),
              if (message.isNotEmpty) Text(message),
            ],
          ),
        ),
      ),
    );
  }
}
