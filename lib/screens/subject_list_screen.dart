import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';
import '../widgets/subject_tile.dart';

class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SubjectProvider>(
      builder: (context, provider, child) {
        if (provider.subjects.isEmpty) {
          return const Center(child: Text("No subjects added yet."));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: provider.subjects.length,
          itemBuilder: (context, index) {
            final subject = provider.subjects[index];

            return Dismissible(
              key: ValueKey(subject.name + index.toString()),

              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                color: Theme.of(context).colorScheme.error,
                child: Icon(
                  Icons.delete,
                  color: Theme.of(context).colorScheme.onError,
                ),
              ),

              direction: DismissDirection.endToStart,

              onDismissed: (_) {
                provider.deleteSubject(index);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${subject.name} deleted")),
                );
              },

              child: SubjectTile(subject: subject),
            );
          },
        );
      },
    );
  }
}
