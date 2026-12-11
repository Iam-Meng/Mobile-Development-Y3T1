// Problem: red line. Fix how isLongEnough is used, not the getter itself.
// Fix:
//
// Hint: do you use a getter like a function, or like a field?

import 'package:flutter/material.dart';

class TitleCheck extends StatelessWidget {
  const TitleCheck({super.key, required this.title});

  final String title;

  bool get isLongEnough => title.length >= 3;

  @override
  Widget build(BuildContext context) {
    if (isLongEnough) {
      return Text('$title: OK');
    }
    return Text('$title: 3 letters min');
  }
}
