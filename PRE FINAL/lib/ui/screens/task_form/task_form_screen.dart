// TaskFormScreen
import 'package:flutter/material.dart';

import '../../../models/member.dart';
import '../../../models/task.dart';
import '../../../services/task_service.dart';
import '../../widgets/button/app_button.dart';

class TaskFormScreen extends StatefulWidget {
  final TaskService service;

  const TaskFormScreen({super.key, required this.service});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final durationController = TextEditingController();
  final Set<Member> selectedMembers = {};

  @override
  void dispose() {
    titleController.dispose();
    durationController.dispose();
    super.dispose();
  }

  void createTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final task = Task(
      title: titleController.text.trim(),
      durationInHours: int.parse(durationController.text.trim()),
      members: selectedMembers.toList(),
    );
    widget.service.addTask(task);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create a new task')),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: titleController,
                        maxLength: 50,
                        decoration: const InputDecoration(
                          hintText: 'Tasks title',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter a task title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: durationController,
                        maxLength: 50,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          hintText: 'Task duration in hours',
                        ),
                        validator: (value) {
                          final duration = int.tryParse(value?.trim() ?? '');
                          if (duration == null) {
                            return 'Enter a number of hours';
                          }
                          if (duration < 1 || duration > 30) {
                            return 'Enter a duration between 1 and 30 hours';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Assigned members (${selectedMembers.length} selected)',
                      ),
                      const SizedBox(height: 8),
                      ...Member.values.map((member) {
                        final bool isSelected = selectedMembers.contains(
                          member,
                        );

                        return Card(
                          color: isSelected
                              ? Colors.lightBlue.shade300
                              : Colors.grey.shade200,
                          elevation: 0,
                          margin: const EdgeInsets.only(
                            bottom: 8,
                            left: 12,
                            right: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  selectedMembers.remove(member);
                                } else {
                                  selectedMembers.add(member);
                                }
                              });
                            },
                            leading: CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(member.imagePath),
                            ),
                            title: Text(member.name),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: AppButton(text: 'Create Task', onPressed: createTask),
            ),
          ],
        ),
      ),
    );
  }
}
