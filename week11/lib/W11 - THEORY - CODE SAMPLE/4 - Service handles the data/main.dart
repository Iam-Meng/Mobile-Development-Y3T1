import 'package:flutter/material.dart';
import 'package:g2/service/expenses_service.dart';

import 'ui/expenses/expenses_screen.dart';

void main() {
  ExpensesService expenseService = ExpensesService();

  
  runApp(
     MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpensesScreen(expenseService: expenseService,),
    ),
  );
}
