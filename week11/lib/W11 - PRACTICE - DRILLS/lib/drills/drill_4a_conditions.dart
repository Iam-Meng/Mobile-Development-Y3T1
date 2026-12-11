// Problem: red line. Show "No books yet" when the list is empty,
//          otherwise the real count, like "3 books".
// Fix:
//
// Hint: a ternary always has 2 answers:  condition ? this : that

import 'package:flutter/material.dart';

class BookCount extends StatelessWidget {
  const BookCount({super.key, required this.books});

  final List<String> books;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: books.isEmpty ? const Text('No books yet') : Text('${books.length} books'),
    );
  }
}
