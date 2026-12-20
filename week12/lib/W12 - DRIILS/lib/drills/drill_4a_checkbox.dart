// Problem: red line. The box must be ticked, then unticked, at each tap.
// Fix:
//
// Hint: read the red line: value is a bool?, isAccepted is a bool.
//       What do you do when a value could be null?

import 'package:flutter/material.dart';

class AcceptBox extends StatefulWidget {
  const AcceptBox({super.key});

  @override
  State<AcceptBox> createState() => _AcceptBoxState();
}

class _AcceptBoxState extends State<AcceptBox> {
  bool isAccepted = false;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: const Text('I accept the rules'),
      value: isAccepted,
      onChanged: (value) {
        setState(() {
          isAccepted = value ?? false;
        });
      },
    );
  }
}
