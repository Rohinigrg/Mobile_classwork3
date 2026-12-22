

import 'package:classwork3/model/student_model.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() =>
      _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();

  String? _selectedCity;

  List<StudentModel> _students = [];

  final List<DropdownMenuItem<String>> _cities = [
    const DropdownMenuItem(
      value: 'Chitwan',
      child: Text('Chitwan'),
    ),
    const DropdownMenuItem(
      value: 'Kathmandu',
      child: Text('Kathmandu'),
    ),
    const DropdownMenuItem(
      value: 'Pokhara',
      child: Text('Pokhara'),
    ),
  ];

  void _addStudent() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        StudentModel student = StudentModel(
          name: nameController.text,
          age: ageController.text,
          city: _selectedCity!,
        );

        _students.add(student);
      });

      nameController.clear();
      ageController.clear();

      setState(() {
        _selectedCity = null;
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter full name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: ageController,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter age';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: _selectedCity,
                items: _cities,
                onChanged: (value) {
                  setState(() {
                    _selectedCity = value;
                  });
                },
                decoration: const InputDecoration(
                  labelText: 'Select City',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null) {
                    return 'Please select a city';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _addStudent,
                child: const Text('Add Student'),
              ),

              const SizedBox(height: 20),

              if (_students.isEmpty)
                const Text(
                  'No Data',
                  textAlign: TextAlign.center,
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _students.length,
                  itemBuilder: (context, index) {
                    final student = _students[index];

                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(
                          '${student.name} ${student.age}',
                        ),
                        subtitle: Text(
                          'City: ${student.city}',
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
