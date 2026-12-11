import 'package:flutter/material.dart';

enum Mood {
  happy('Happy', Icons.sentiment_very_satisfied, Colors.green),
  calm('Calm', Icons.sentiment_satisfied, Colors.blue),
  sad('Sad', Icons.sentiment_dissatisfied, Colors.orange),
  angry('Angry', Icons.sentiment_very_dissatisfied, Colors.red);

  final String label;
  final IconData icon;
  final Color color;

  const Mood(this.label, this.icon, this.color);
}
