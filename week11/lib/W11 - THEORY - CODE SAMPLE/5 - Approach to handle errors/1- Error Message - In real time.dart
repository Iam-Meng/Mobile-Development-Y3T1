import 'package:flutter/material.dart';

class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  String value = '';

  bool get showMessage => value.isNotEmpty;

  bool get isValueValid => value.length >= 5;

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min - Now ${value.length}";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: (text) {
            setState(() {
              value = text;
            });
          },
        ),

        if (showMessage) Text(messageText, style: TextStyle(color: messageColor),)
      ],
    );
  }
}
