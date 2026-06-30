import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';

class AddSubjectScreen extends StatelessWidget {
  const AddSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    final TextEditingController nameController = TextEditingController();

    final TextEditingController markController = TextEditingController();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),

      child: Form(
        key: formKey,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            Text(
              "Add Subject",
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: nameController,

              decoration: const InputDecoration(
                labelText: "Subject Name",
                prefixIcon: Icon(Icons.book),
              ),

              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Please enter subject name";
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: markController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: "Marks",
                prefixIcon: Icon(Icons.grade),
              ),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter marks";
                }

                final mark = double.tryParse(value);

                if (mark == null) {
                  return "Enter a valid number";
                }

                if (mark < 0 || mark > 100) {
                  return "Marks must be between 0 and 100";
                }

                return null;
              },
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              icon: const Icon(Icons.save),

              label: const Text("Add Subject"),

              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Provider.of<SubjectProvider>(
                    context,
                    listen: false,
                  ).addSubject(
                    nameController.text.trim(),
                    double.parse(markController.text),
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Subject Added Successfully")),
                  );

                  nameController.clear();
                  markController.clear();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
