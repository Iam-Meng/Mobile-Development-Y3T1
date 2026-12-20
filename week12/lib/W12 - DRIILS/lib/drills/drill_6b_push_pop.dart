// Problem: 1. Tap Emma: the details screen shows Dune.
//             It must show the book you tapped.
//          2. Tap Like 3 times, open a book, tap Back to the list: the
//             likes are 0 again, and there is an arrow at the top left.
//             You must come back to the same list, with your 3 likes.
// Fix:
//
// Hint 1: which title does the list send to BookDetailsScreen?
// Hint 2: push always puts a NEW screen on top. The list is still there,
//         under the details. How do you remove the screen on top?

import 'package:flutter/material.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final List<String> books = ['Dune', 'Emma', 'Ulysses'];
  int likes = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 6B: Push and pop')),
      body: Column(
        children: [
          for (String book in books)
            ListTile(
              title: Text(book),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookDetailsScreen(title: books[books.indexOf(book)]),
                  ),
                );
              },
            ),
          Text('Likes: $likes'),
          ElevatedButton(
            onPressed: () {
              setState(() {
                likes++;
              });
            },
            child: const Text('Like'),
          ),
        ],
      ),
    );
  }
}

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: Center(
        child: Column(
          children: [
            Text('Book: $title'),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BookListScreen(),
                  ),
                );
              },
              child: const Text('Back to the list'),
            ),
          ],
        ),
      ),
    );
  }
}
