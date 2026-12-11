// Problem: tap the star: nothing changes on the screen.
//          The star must fill in, and a second tap must empty it.
// Fix:
//
// Hint: add print(isFavourite); in onPressed. The value does change...
//       so who tells Flutter to build the screen again?

import 'package:flutter/material.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  bool isFavourite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 2B: setState')),
      body: Center(
        child: IconButton(
          iconSize: 64,
          onPressed: () {
            setState(() {
              isFavourite = !isFavourite;
            });
          },
          icon: Icon(isFavourite ? Icons.star : Icons.star_border),
        ),
      ),
    );
  }
}
