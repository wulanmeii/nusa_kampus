import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/announcement_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/ui/announcements/announcements_view_model.dart';

void main() {
  test('AnnouncementsViewModel memuat daftar pengumuman tanpa error', () async {
    final service = CampusService(delay: Duration.zero);
    final repo = AnnouncementRepository(service: service);
    final viewModel = AnnouncementsViewModel(repository: repo);

    await viewModel.load();

    expect(viewModel.isLoading, false);
    expect(viewModel.error, isNull);
    expect(viewModel.announcements.length, 2);
    expect(viewModel.announcements.first.title, contains('UTS'));
  });
}
