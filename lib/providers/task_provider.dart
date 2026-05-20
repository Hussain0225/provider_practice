import 'package:flutter/material.dart';

class Task {
  String title;
  bool completed;

  Task({
    required this.title,
    this.completed = false,
  });
}

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  int get completedTaskCount =>
      _tasks.where((task) => task.completed).length;

  void addTask(String title) {
    if (title.trim().isEmpty) return;

    _tasks.add(
      Task(title: title),
    );

    notifyListeners();
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }

  void toggleTask(int index, bool value) {
    _tasks[index].completed = value;
    notifyListeners();
  }
}