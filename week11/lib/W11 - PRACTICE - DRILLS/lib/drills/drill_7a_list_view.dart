// Problem: yellow and black stripes at the bottom of the screen,
//          and you can't scroll down to Book 30.
// Fix:
//
// Hint 1: a Column puts all its children on the screen at once,
//         even when they don't fit.
// Hint 2: which list widget scrolls, and builds a row only when
//         it is needed? It needs a count and a builder.

import 'package:flutter/material.dart';

const List<String> _books = [
  'Book 1', 'Book 2', 'Book 3', 'Book 4', 'Book 5', 'Book 6',
  'Book 7', 'Book 8', 'Book 9', 'Book 10', 'Book 11', 'Book 12',
  'Book 13', 'Book 14', 'Book 15', 'Book 16', 'Book 17', 'Book 18',
  'Book 19', 'Book 20', 'Book 21', 'Book 22', 'Book 23', 'Book 24',
  'Book 25', 'Book 26', 'Book 27', 'Book 28', 'Book 29', 'Book 30',
];

class LongListScreen extends StatelessWidget {
  const LongListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 7A: List view')),
      body: Column(
        children: [
          for (String book in _books)
            ListTile(
              leading: const Icon(Icons.book),
              title: Text(book),
            ),
        ],
      ),
    );
  }
}
