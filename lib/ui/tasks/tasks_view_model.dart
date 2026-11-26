import 'package:flutter/foundation.dart';

import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';

class TasksViewModel extends ChangeNotifier {
  TasksViewModel({required TaskRepository repository})
    : _repository = repository {
    _repository.addListener(notifyListeners);
    load();
  }

  final TaskRepository _repository;
  bool _isLoading = false;
  Object? _error;

  bool get isLoading => _isLoading;
  Object? get error => _error;
  List<Task> get pendingTasks =>
      _repository.tasks.where((t) => !t.done).toList();
  List<Task> get completedTasks =>
      _repository.tasks.where((t) => t.done).toList();

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _repository.getTasks();
    } catch (e) {
      _error = e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggle(Task task) async {
    await _repository.setDone(task.id, !task.done);
  }

  @override
  void dispose() {
    _repository.removeListener(notifyListeners);
    super.dispose();
  }
}
