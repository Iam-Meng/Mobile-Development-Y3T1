import 'package:flutter/material.dart';

enum Activity {
  hiking(label: 'Hiking', icon: Icons.hiking),
  swimming(label: 'Swimming', icon: Icons.pool),
  sightseeing(label: 'Sightseeing', icon: Icons.camera_alt),
  dining(label: 'Dining', icon: Icons.restaurant),
  camping(label: 'Camping', icon: Icons.cabin);

  const Activity({required this.label, required this.icon});

  final String label;
  final IconData icon;
}
