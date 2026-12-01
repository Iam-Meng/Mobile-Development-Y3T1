import 'package:flutter/material.dart';

class ExpensesForm extends StatefulWidget {
  const ExpensesForm({super.key});

  @override
  State<ExpensesForm> createState() => _ExpensesFormState();
}

class _ExpensesFormState extends State<ExpensesForm> {
  String title = "";
  String amount = "";

  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  void onCancel(BuildContext context) {
    Navigator.pop(context);
  }

  void onAdd(BuildContext context) {
    print("Title = $title  - Amount = $amount");
    Navigator.pop(context);
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          SizedBox(height: 20),
          Text("New Expense", style: TextStyle(fontSize: 20)),
          SizedBox(height: 20),
          TextField(
            controller: titleController,
            decoration: InputDecoration(label: Text("Title")),
          ),
          SizedBox(height: 20),
          TextField(
            controller: amountController,
            decoration: InputDecoration(label: Text("Amount")),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => onCancel(context),
                child: Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () => onAdd(context),
                child: Text("Add"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
