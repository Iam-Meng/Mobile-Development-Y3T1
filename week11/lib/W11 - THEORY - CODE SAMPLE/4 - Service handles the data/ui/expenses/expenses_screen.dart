import 'package:flutter/material.dart';
import 'package:g2/models/expense.dart';
import 'package:g2/service/expenses_service.dart';

import 'expenses_form.dart';
import 'expenses_tile.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key, required this.expenseService});

  final ExpensesService expenseService;

  @override
  State<ExpensesScreen> createState() {
    return _ExpensesScreenState();
  }
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  void onAddExpense(Expense newExpense) {}

  void onAddPressed(BuildContext context) async {
    Expense? newExpense = await showModalBottomSheet<Expense>(
      isScrollControlled: true,
      builder: (context) => ExpenseForm(),
      context: context,
    );

    if (newExpense != null) {
      widget.expenseService.addExpense(newExpense);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => onAddPressed(context),
            icon: Icon(Icons.add),
          ),
        ],
        backgroundColor: Colors.blue[700],
        title: const Text('Ronan-The-Best Expenses App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.builder(
          itemCount: widget.expenseService.expense.length,
          itemBuilder: (context, i) => ExpenseTile(expense: widget.expenseService.expense[i]),
        ),
      ),
    );
  }
}
