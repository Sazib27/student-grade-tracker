import 'package:flutter/material.dart';

import '../models/subject.dart';

class SubjectTile extends StatelessWidget {
  final Subject subject;

  const SubjectTile({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: Text(
            subject.grade,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(subject.name),
        subtitle: Text("Marks: ${subject.mark.toStringAsFixed(1)}"),
        trailing: Text(
          subject.grade,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
