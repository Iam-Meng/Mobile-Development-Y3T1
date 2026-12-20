// Problem: type 20 and tap Add: the total is 20, good.
//          Now type abc and tap Add: nothing on the screen, and an
//          exception in the terminal.
//          'Enter a whole number' must show under the field, and the total
//          must not change. With a correct number, the error goes away.
// Fix:
//
// Hint: int.parse crashes when the text is not a number. Its brother
//       int.tryParse doesn't crash: what does it give you instead?

import 'package:flutter/material.dart';

class PagesReadScreen extends StatefulWidget {
  const PagesReadScreen({super.key});

  @override
  State<PagesReadScreen> createState() => _PagesReadScreenState();
}

class _PagesReadScreenState extends State<PagesReadScreen> {
  final pagesController = TextEditingController();
  int total = 0;
  String? errorText;

  @override
  void dispose() {
    pagesController.dispose();
    super.dispose();
  }

  void onAddPressed() {
    final int pages = int.tryParse(pagesController.text) ?? -1;
    if (pages < 0) {
      setState(() {
        errorText = 'Enter a whole number';
      });
      return;
    }
    setState(() {
      errorText = null;
      total = total + pages;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 3B: Integer')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: pagesController,
              decoration: InputDecoration(
                label: const Text('Pages read today'),
                errorText: errorText,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: onAddPressed, child: const Text('Add')),
            Text('Total: $total pages'),
          ],
        ),
      ),
    );
  }
}
