// Problem: Home > Score > Passed or Failed > Home.
//          Type any score and tap See result: always Passed, with score 0.
//          Then tap Back to Home: nothing happens.
//          Complete the 3 TODOs:
//          - Not a whole number (abc): stay on Score, and show
//            'Enter a whole number' under the field.
//          - 50 or more: open Passed. Under 50: open Failed.
//            Both show the score you typed.
//          - Back to Home goes back to Home, from Passed and from Failed.
// Fix:
//
// Hint 1: TODO 1 is like drill 3B, TODO 3 is like drill 7A.
// Hint 2: for TODO 2, use an if / else with one push in each. Both screens
//         receive the score as an int.

import 'package:flutter/material.dart';

class ExamHomeScreen extends StatelessWidget {
  const ExamHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 7B: Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ScoreScreen()),
            );
          },
          child: const Text('Enter my score'),
        ),
      ),
    );
  }
}

class ScoreScreen extends StatefulWidget {
  const ScoreScreen({super.key});

  @override
  State<ScoreScreen> createState() => _ScoreScreenState();
}

class _ScoreScreenState extends State<ScoreScreen> {
  final scoreController = TextEditingController();
  String? errorText;

  @override
  void dispose() {
    scoreController.dispose();
    super.dispose();
  }

  void onResultPressed() {
    // TODO 1: if the text is not a whole number, show the error and stop

    // TODO 2: 50 or more: open PassedScreen. Under 50: open FailedScreen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PassedScreen(score: 0)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Score')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: scoreController,
              decoration: InputDecoration(
                label: const Text('Score (0 to 100)'),
                errorText: errorText,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onResultPressed,
              child: const Text('See result'),
            ),
          ],
        ),
      ),
    );
  }
}

class PassedScreen extends StatelessWidget {
  const PassedScreen({super.key, required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Passed')),
      body: Center(
        child: Column(
          children: [
            Text('Well done! Score: $score'),
            ElevatedButton(
              onPressed: () {
                // TODO 3: go back to Home
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}

class FailedScreen extends StatelessWidget {
  const FailedScreen({super.key, required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Failed')),
      body: Center(
        child: Column(
          children: [
            Text('Try again! Score: $score'),
            ElevatedButton(
              onPressed: () {
                // TODO 3: go back to Home
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
