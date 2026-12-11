// Problem: red line. The Like button must add 1 like at each tap.
// Fix:
//
// Hint: read the red line. What does it say about likes?

import 'package:flutter/material.dart';

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  int likes = 0;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          likes++;
        });
      },
      child: Text('Likes: $likes'),
    );
  }
}
