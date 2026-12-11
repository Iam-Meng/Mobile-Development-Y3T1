// Problem: tap the 4th star: the rating stays 0.
//          The rating must become the star you tapped (1 to 5).
// Fix:
//
// Hint: StarRow calls onRate. Which value does it send to the parent?

import 'package:flutter/material.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int rating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 6B: Callback')),
      body: Column(
        children: [
          StarRow(
            rating: rating,
            onRate: (value) {
              setState(() {
                rating = value;
              });
            },
          ),
          Text('Rating: $rating'),
        ],
      ),
    );
  }
}

class StarRow extends StatelessWidget {
  const StarRow({super.key, required this.rating, required this.onRate});

  final int rating;
  final void Function(int) onRate;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int star = 1; star <= 5; star++)
          IconButton(
            onPressed: () => onRate(star),
            icon: Icon(star <= rating ? Icons.star : Icons.star_border),
          ),
      ],
    );
  }
}
