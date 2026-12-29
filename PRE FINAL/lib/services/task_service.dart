// TaskService
import '../models/member.dart';
import '../models/task.dart';

class TaskService {
  final List<Task> tasks = [
    Task(
      title: 'Task 1',
      durationInHours: 1,
      members: [Member.alex, Member.daniel],
    ),
    Task(
      title: 'Task 2',
      durationInHours: 2,
      members: [Member.noah, Member.mia],
    ),
    Task(
      title: 'Ronan the best',
      durationInHours: 30,
      members: [Member.alex, Member.daniel, Member.ethan, Member.jacob],
    ),
  ];

  void addTask(Task task) {
    tasks.add(task);
  }
}
