// Problem: red line. Mood is in lib/models/mood.dart.
// Fix:
//
// Hint: click on the red word Mood, then on the 💡
//       (or Ctrl+. / Mac: Cmd+.): "Import library". Pick YOUR file.
//       Then read the line it added at the top.

import 'package:flutter/material.dart';
import '../models/mood.dart';


class MoodLabel extends StatelessWidget {
  const MoodLabel({super.key, required this.mood});

  final Mood mood;

  @override
  Widget build(BuildContext context) {
    return Text(mood.label);
  }
}
