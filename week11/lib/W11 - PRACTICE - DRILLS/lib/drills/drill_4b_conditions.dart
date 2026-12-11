// Problem: tap Clear all: the books are gone, but the button is still
//          there and does nothing. Show Clear all only when there are books.
// Fix:
//
// Hint: inside children: [ ], a widget can have an if in front of it.

import 'package:flutter/material.dart';

class ClearAllScreen extends StatefulWidget {
  const ClearAllScreen({super.key});

  @override
  State<ClearAllScreen> createState() => _ClearAllScreenState();
}

class _ClearAllScreenState extends State<ClearAllScreen> {
  final List<String> books = ['Dune', 'Emma', 'Ulysses'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 4B: Conditions')),
      body: Column(
        children: [
          if (books.isNotEmpty)
          for (String book in books) ListTile(title: Text(book)),
          TextButton(
            onPressed: () {
              setState(() {
                books.clear();
              });
            },
            child: const Text('Clear all'),
          ),
        ],
      ),
    );
  }
}
