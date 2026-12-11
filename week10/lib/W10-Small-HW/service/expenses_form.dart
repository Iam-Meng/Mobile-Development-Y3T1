import 'package:flutter/material.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  static const String defaultTitle = "NEW EXPENSE";
  static const String defaultAmount = "0";

  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _titleController.text = defaultTitle;
    _amountController.text = defaultAmount;
  }

  void onResetPressed() {
    _titleController.text = defaultTitle;
    _amountController.text = defaultAmount;
  }

  void onAddPressed() {
    String title = _titleController.text;
    String amount = _amountController.text;
    print("Title: $title, Amount: $amount");
  }

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: const InputDecoration(label: Text('Title')),
          ),
          SizedBox(height: 20),
          TextField(
            controller: _amountController,
            maxLength: 50,
            decoration: InputDecoration(label: const Text('Amount')),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: onCancelPressed,
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: onResetPressed,
                child: const Text("Reset"),
              ),
              ElevatedButton(
                onPressed: onAddPressed,
                child: const Text("Save"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
