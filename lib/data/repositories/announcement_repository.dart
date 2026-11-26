import '../../domain/models/announcement.dart';
import '../services/campus_service.dart';

class AnnouncementRepository {
  AnnouncementRepository({required CampusService service}) : _service = service;
  final CampusService _service;
  List<Announcement>? _cache;

  Future<List<Announcement>> getAnnouncements() async {
    if (_cache != null) return _cache!;
    final data = await _service.getAnnouncements();
    _cache = data.map((json) => Announcement.fromJson(json)).toList();
    return _cache!;
  }
}
