import 'package:uuid/uuid.dart';

enum ExpenseType { food, travel, leisure, work }

Uuid idGenerator = Uuid();

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.dateTime,
    required this.type,
  }) : id = idGenerator.v4();

  late String id;
  final String title;
  final double amount;
  final DateTime dateTime;
  final ExpenseType type;
}
