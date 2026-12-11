// Problem: red lines. Book is in lib/models/book.dart, another folder.
//          This time, write the import line by hand first.
// Fix:
//
// Hint: this file is in lib/drills. From here, .. goes up one folder.
//       Not sure? Check with the 💡, and compare with your line.

import 'package:flutter/material.dart';
import '../models/book.dart';

class BookTile extends StatelessWidget {
  const BookTile({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(book.title),
      trailing: Text('${book.pages} pages'),
    );
  }
}
