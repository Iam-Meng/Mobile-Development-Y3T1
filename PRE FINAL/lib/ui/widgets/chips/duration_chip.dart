import 'package:flutter/material.dart';

///
/// A chip to display duration
///
class DurationChip extends StatelessWidget {
  const DurationChip({super.key, required this.duration});

  final int duration;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    if (duration < 10) {
      backgroundColor = Colors.green;
    } else if (duration <= 20) {
      backgroundColor = Colors.orange;
    } else {
      backgroundColor = Colors.red;
    }

    return Chip(
      label: Text('${duration} H'),
      backgroundColor: backgroundColor,
      labelStyle: const TextStyle(color: Colors.black),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
      side: BorderSide.none,
    );
  }
}
