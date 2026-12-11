import '../models/expense.dart';

class ExpensesService {
  List<Expense> _expenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.leisure,
    ),
    Expense(
      title: 'Salad',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.food,
    ),
    Expense(
      title: 'Guitar',
      amount: 22.69,
      date: DateTime.now(),
      category: Category.work,
    ),
  ];

  List<Expense> get expenses => List.unmodifiable(_expenses);

  void addExpense(Expense e) {
    _expenses.add(e);
  }
}
