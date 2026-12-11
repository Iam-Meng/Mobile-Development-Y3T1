import 'package:flutter/material.dart';
import 'package:g2/models/expense.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  static const defaultValue = "NEW EXPENSE";
  static const defaultAmount = "10";

  final _titleController = TextEditingController(text: defaultValue);
  final _amountController = TextEditingController(text: defaultAmount);

  void onResetPressed() {
    _titleController.text = defaultValue;
    _amountController.text = defaultAmount;
  }

  void onAddPressed() {
    String title = _titleController.text;
    String amount = _amountController.text;

    Expense newExpense = Expense(
      title: title,
      amount: double.parse(amount),
      date: DateTime.now(),
      category: Category.travel,
    );

   
    Navigator.pop<Expense>(context, newExpense);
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
              ElevatedButton(onPressed: onCancelPressed, child: Text("Cancel")),
              ElevatedButton(onPressed: onResetPressed, child: Text("Reset")),
              ElevatedButton(onPressed: onAddPressed, child: Text("Add")),
            ],
          ),
        ],
      ),
    );
  }
}
