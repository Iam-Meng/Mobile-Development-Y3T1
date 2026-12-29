import 'member.dart';

class Task {
  final String title;
  final int durationInHours;
  final List<Member> members;

  Task({
    required this.title,
    required this.durationInHours,
    required this.members,
  });
}
