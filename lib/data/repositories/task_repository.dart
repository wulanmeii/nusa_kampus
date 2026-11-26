import 'package:flutter/foundation.dart';

import '../../domain/models/task.dart';
import '../services/campus_service.dart';

class TaskRepository extends ChangeNotifier {
  TaskRepository({required CampusService service}) : _service = service;
  final CampusService _service;
  List<Task>? _cache;

  List<Task> get tasks => List.unmodifiable(_cache ?? const <Task>[]);

  Future<List<Task>> getTasks() async {
    if (_cache != null) return tasks;
    final data = await _service.getTasks();
    _cache = data.map((json) => Task.fromJson(json)).toList();
    notifyListeners();
    return tasks;
  }

  Future<void> setDone(String id, bool done) async {
    await _service.updateTask(id, done: done);
    _cache = [
      for (final task in _cache ?? const <Task>[])
        task.id == id ? task.copyWith(done: done) : task,
    ];
    notifyListeners();
  }
}
