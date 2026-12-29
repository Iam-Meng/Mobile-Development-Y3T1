import 'package:flutter/material.dart';

import '../../services/trip_service.dart';
import 'trip_form.dart';
import '../../models/trip.dart';

class TripListScreen extends StatefulWidget {
  const TripListScreen({super.key, required this.tripService});

  final TripService tripService;

  @override
  State<TripListScreen> createState() => _TripListScreenState();
}

class _TripListScreenState extends State<TripListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip List', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () async {
              final newTrip = await Navigator.push<Trip>(
                context,
                MaterialPageRoute(builder: (_) => const TripForm()),
              );
              if (newTrip == null || !mounted) return;
              setState(() {
                widget.tripService.addTrip(newTrip);
              });
            },
          ),
        ],
      ),
      body: ListView(
        children: widget.tripService.trips.map((trip) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 16,
                          runSpacing: 8,
                          children: trip.activities
                              .map(
                                (activity) => Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(activity.icon),
                                    const SizedBox(width: 8),
                                    Text(activity.label),
                                  ],
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 12),
                        Text('Destination: ${trip.destination}'),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Text('Days: ${trip.days}'),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
