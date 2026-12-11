// Problem: red line. The parent must know which star (1 to 5) was tapped.
// Fix:
//
// Hint: read the type of onRate. How many values can it receive?

import 'package:flutter/material.dart';

class StarButtons extends StatelessWidget {
  const StarButtons({super.key, required this.onRate});

  final void Function(int) onRate;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int star = 1; star <= 5; star++)
          IconButton(
            onPressed: () => onRate(star),
            icon: const Icon(Icons.star_border),
          ),
      ],
    );
  }
}
