// Problem: red line. Show one Text per mood (Happy, Calm, Sad, Angry).
// Fix:
//
// Hint: Mood is the enum itself, not a list. Which property of an enum
//       gives the list of all its values?

import 'package:flutter/material.dart';

import '../models/mood.dart';

class MoodNames extends StatelessWidget {
  const MoodNames({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (Mood mood in Mood.values) Text(mood.label),
      ],
    );
  }
}
