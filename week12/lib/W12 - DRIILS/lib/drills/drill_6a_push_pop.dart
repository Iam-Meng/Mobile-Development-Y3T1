// Problem: red line. The button must open AboutScreen.
// Fix:
//
// Hint: push doesn't take a screen, it takes a route. Which route has
//       a builder that makes the screen?

import 'package:flutter/material.dart';

class OpenAboutButton extends StatelessWidget {
  const OpenAboutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AboutScreen()),
        );
      },
      child: const Text('About'),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Center(child: Text('My book app')),
    );
  }
}
