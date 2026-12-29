import '../models/trip.dart';
import '../models/activity.dart';

class TripService {
  final List<Trip> trips = [
    Trip(
      destination: 'Paris',
      days: 5,
      activities: [Activity.sightseeing, Activity.dining],
    ),
    Trip(
      destination: 'New York',
      days: 7,
      activities: [Activity.sightseeing, Activity.dining, Activity.hiking],
    ),
    Trip(
      destination: 'Tokyo',
      days: 10,
      activities: [Activity.sightseeing, Activity.dining, Activity.swimming],
    ),
  ];

  void addTrip(Trip trip) {
    trips.add(trip);
  }

  int get totalDays => trips.fold(0, (sum, trip) => sum + trip.days);
}
