// Problem: each row shows Mood.happy, Mood.calm...
//          It must show the mood's icon, in the mood's color, then its
//          label: Happy, Calm...
// Fix:
//
// Hint: open lib/models/mood.dart. What does each Mood hold?

import 'package:flutter/material.dart';

import '../models/mood.dart';

class MoodListScreen extends StatelessWidget {
  const MoodListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 5B: Enum')),
      body: Column(
        children: [
          for (Mood mood in Mood.values)
            ListTile(
              leading: Icon(mood.icon),
              iconColor: mood.color,
              title: Text('$mood'),
            ),
        ],
      ),
    );
  }
}
