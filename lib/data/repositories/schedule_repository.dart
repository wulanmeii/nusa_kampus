import '../../domain/models/course.dart';
import '../services/campus_service.dart';

class ScheduleRepository {
  ScheduleRepository({required CampusService service}) : _service = service;
  final CampusService _service;
  List<Course>? _cache;

  Future<List<Course>> getSchedule() async {
    if (_cache != null) return _cache!;
    final data = await _service.getSchedule();
    _cache = data.map((json) => Course.fromJson(json)).toList();
    return _cache!;
  }
}
