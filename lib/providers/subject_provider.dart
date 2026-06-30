import 'package:flutter/material.dart';
import '../models/subject.dart';

class SubjectProvider extends ChangeNotifier {
  final List<Subject> _subjects = [];

  // Getter to access the subject list
  List<Subject> get subjects => _subjects;

  // Add a new subject
  void addSubject(String name, double mark) {
    _subjects.add(Subject(name: name, mark: mark));

    notifyListeners();
  }

  // Delete subject
  void deleteSubject(int index) {
    _subjects.removeAt(index);
    notifyListeners();
  }

  // Total number of subjects
  int get totalSubjects => _subjects.length;

  // Average mark
  double get averageMark {
    if (_subjects.isEmpty) return 0;

    double total = _subjects.fold(0, (sum, subject) => sum + subject.mark);

    return total / _subjects.length;
  }

  // Overall grade
  String get overallGrade {
    double avg = averageMark;

    if (avg >= 80) {
      return "A";
    } else if (avg >= 65) {
      return "B";
    } else if (avg >= 50) {
      return "C";
    } else {
      return "F";
    }
  }

  // Passing subjects (Requirement: .where())
  List<Subject> get passingSubjects {
    return _subjects.where((subject) => subject.mark >= 50).toList();
  }

  // Subject names (Requirement: .map())
  List<String> get subjectNames {
    return _subjects.map((subject) => subject.name).toList();
  }
}
