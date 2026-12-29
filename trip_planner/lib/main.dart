import 'package:flutter/material.dart';

import 'services/trip_service.dart';
import 'ui/screen/trip_list.dart';

void main() {
  final tripService = TripService();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: TripListScreen(tripService: tripService)),
    ),
  );
}
