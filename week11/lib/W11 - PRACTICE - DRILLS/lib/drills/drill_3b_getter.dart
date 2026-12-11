// Problem: type Dune: the screen still says "Too short".
//          From 3 letters, it must say "OK". Under 3, "Too short".
// Fix:
//
// Hint: message is stored once and never changes. Could it be computed
//       from title instead, each time it is read? (a getter)

import 'package:flutter/material.dart';

class TitleStatusScreen extends StatefulWidget {
  const TitleStatusScreen({super.key});

  @override
  State<TitleStatusScreen> createState() => _TitleStatusScreenState();
}

class _TitleStatusScreenState extends State<TitleStatusScreen> {
  String title = '';
  // String message = 'Too short';
  String get message => title.length < 3 ? 'Too short' : 'OK';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 3B: Getter')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(label: Text('Title')),
              onChanged: (text) {
                setState(() {
                  title = text;
                });
              },
            ),
            Text(message),
          ],
        ),
      ),
    );
  }
}
