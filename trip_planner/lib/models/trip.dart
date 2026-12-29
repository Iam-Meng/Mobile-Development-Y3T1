import 'activity.dart';

class Trip {
  final String destination;
  final int days;
  final List<Activity> activities;

  const Trip({
    required this.destination,
    required this.days,
    required this.activities,
  });
}
