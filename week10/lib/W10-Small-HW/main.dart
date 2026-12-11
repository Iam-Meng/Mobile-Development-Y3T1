import 'package:flutter/material.dart';
import 'service/expenses_service.dart';

import 'ui/expenses/expenses_screen.dart';

void main() {
  ExpensesService expensesService = ExpensesService();
  runApp(
     MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpensesScreen(expensesService: expensesService,),
    ),
  );
}
