import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SubjectProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "Result Summary",
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),

                      const SizedBox(height: 20),

                      ListTile(
                        leading: Icon(
                          Icons.menu_book,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        title: const Text("Total Subjects"),
                        trailing: Text(
                          provider.totalSubjects.toString(),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),

                      const Divider(),

                      ListTile(
                        leading: Icon(
                          Icons.calculate,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        title: const Text("Average Mark"),
                        trailing: Text(
                          provider.averageMark.toStringAsFixed(2),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),

                      const Divider(),

                      ListTile(
                        leading: Icon(
                          Icons.emoji_events,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        title: const Text("Overall Grade"),
                        trailing: Text(
                          provider.overallGrade,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),

                      const Divider(),

                      ListTile(
                        leading: Icon(
                          Icons.check_circle,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        title: const Text("Passing Subjects"),
                        trailing: Text(
                          provider.passingSubjects.length.toString(),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Passing Subjects",
                style: Theme.of(context).textTheme.headlineSmall,
              ),

              const SizedBox(height: 10),

              if (provider.passingSubjects.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Center(child: Text("No passing subjects.")),
                  ),
                )
              else
                ...provider.passingSubjects.map(
                  (subject) => Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.school,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(subject.name),
                      subtitle: Text("Marks: ${subject.mark}"),
                      trailing: Text(subject.grade),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
