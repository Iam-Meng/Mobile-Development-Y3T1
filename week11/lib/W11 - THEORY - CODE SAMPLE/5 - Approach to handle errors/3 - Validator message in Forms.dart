import 'package:flutter/material.dart';


class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final _formKey = GlobalKey<FormState>();

  final controller = TextEditingController();

  void add() {
    if (_formKey.currentState!.validate()) {
      print('Added: ${controller.text}');
      controller.clear();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
 

  String? validateName(String? value){
    if (value == null || value.length < 5) {
      final length = value?.length ?? 0;
      return '5 chars min - Now $length';
    }

    return null;  // No error
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
            validator: validateName,
          ),

          const SizedBox(height: 16),

          ElevatedButton(onPressed: add, child: const Text('Add')),
        ],
      ),
    );
  }
}
