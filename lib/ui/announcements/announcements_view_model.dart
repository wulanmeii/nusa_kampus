import 'package:flutter/foundation.dart';

import '../../data/repositories/announcement_repository.dart';
import '../../domain/models/announcement.dart';

class AnnouncementsViewModel extends ChangeNotifier {
  AnnouncementsViewModel({required AnnouncementRepository repository})
    : _repository = repository {
    load();
  }

  final AnnouncementRepository _repository;
  bool _isLoading = false;
  Object? _error;
  List<Announcement> _announcements = [];

  bool get isLoading => _isLoading;
  Object? get error => _error;
  List<Announcement> get announcements => _announcements;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _announcements = await _repository.getAnnouncements();
    } catch (e) {
      _error = e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
