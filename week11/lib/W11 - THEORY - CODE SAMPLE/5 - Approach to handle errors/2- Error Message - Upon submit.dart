import 'package:flutter/material.dart';

class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final controller = TextEditingController();

  bool get showMessage => controller.text.isNotEmpty;

  bool get isValueValid => controller.text.length >= 5;

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min - Now ${controller.text.length}";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  void add() {
    setState(() {});
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: controller),

        if (showMessage)
          Text(messageText, style: TextStyle(color: messageColor)),

        ElevatedButton(
          onPressed: () => setState(() {}),
          child: const Text('Add'),
        ),
      ],
    );
  }
}
