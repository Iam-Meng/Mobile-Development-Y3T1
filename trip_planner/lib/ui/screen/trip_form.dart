import 'package:flutter/material.dart';

import '../../models/activity.dart';
import '../../models/trip.dart';

class TripForm extends StatefulWidget {
  const TripForm({super.key});

  @override
  State<TripForm> createState() => _TripFormState();
}

class _TripFormState extends State<TripForm> {
  final _formKey = GlobalKey<FormState>();
  final _destinationController = TextEditingController();
  final _daysController = TextEditingController();
  final Set<Activity> _selectedActivities = {};

  @override
  void dispose() {
    _destinationController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final newTrip = Trip(
      destination: _destinationController.text.trim(),
      days: int.parse(_daysController.text.trim()),
      activities: _selectedActivities.toList(),
    );

    Navigator.pop(context, newTrip);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Trip', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _destinationController,
              decoration: const InputDecoration(
                labelText: 'Destination',
                hintText: 'e.g. Kyoto',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter a destination';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _daysController,
              decoration: const InputDecoration(
                labelText: 'Days',
                hintText: 'e.g. 5',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                final days = int.tryParse(value?.trim() ?? '');
                if (days == null || days <= 0) {
                  return 'Enter a valid number of days';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Activities',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: Activity.values.map((activity) {
                final selected = _selectedActivities.contains(activity);
                return FilterChip(
                  label: Text(activity.label),
                  avatar: Icon(activity.icon, size: 18),
                  selected: selected,
                  selectedColor: const Color.fromARGB(113, 24, 211, 14),
                  onSelected: (isSelected) {
                    setState(() {
                      if (isSelected) {
                        _selectedActivities.add(activity);
                      } else {
                        _selectedActivities.remove(activity);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: _submit,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Save Trip'),
            ),
          ],
        ),
      ),
    );
  }
}
