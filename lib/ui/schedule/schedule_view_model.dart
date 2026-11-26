import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../domain/models/course.dart';

class ScheduleViewModel extends ChangeNotifier {
  ScheduleViewModel({required ScheduleRepository repository})
    : _repository = repository {
    load();
  }

  final ScheduleRepository _repository;
  bool _isLoading = false;
  Object? _error;
  List<Course> _allCourses = [];
  int _selectedDay = 1; // Default Senin

  bool get isLoading => _isLoading;
  Object? get error => _error;
  int get selectedDay => _selectedDay;
  List<Course> get filteredCourses =>
      _allCourses.where((c) => c.weekday == _selectedDay).toList();

  void selectDay(int day) {
    _selectedDay = day;
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _allCourses = await _repository.getSchedule();
    } catch (e) {
      _error = e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
