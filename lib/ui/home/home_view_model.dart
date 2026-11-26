import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    required ScheduleRepository scheduleRepository,
    required TaskRepository taskRepository,
    DateTime Function()? clock,
  }) : _scheduleRepository = scheduleRepository,
       _taskRepository = taskRepository,
       _clock = clock ?? DateTime.now {
    _taskRepository.addListener(notifyListeners);
    load();
  }

  final ScheduleRepository _scheduleRepository;
  final TaskRepository _taskRepository;
  final DateTime Function() _clock;

  bool _isLoading = false;
  Object? _error;
  List<Course> _schedule = [];

  bool get isLoading => _isLoading;
  Object? get error => _error;

  List<Course> get todayCourses {
    final weekday = _clock().weekday;
    return _schedule.where((c) => c.weekday == weekday).toList();
  }

  List<Task> get pendingTasks =>
      _taskRepository.tasks.where((t) => !t.done).toList()
        ..sort((a, b) => a.due.compareTo(b.due));

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _schedule = await _scheduleRepository.getSchedule();
      await _taskRepository.getTasks();
    } catch (e) {
      _error = e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _taskRepository.removeListener(notifyListeners);
    super.dispose();
  }
}
