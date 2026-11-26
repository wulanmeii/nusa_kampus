import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/announcement_repository.dart';
import '../data/repositories/schedule_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/services/campus_service.dart';

List<SingleChildWidget> get providers => [
  Provider(create: (_) => CampusService()),
  Provider(create: (context) => ScheduleRepository(service: context.read())),
  ChangeNotifierProvider(
    create: (context) => TaskRepository(service: context.read()),
  ),
  Provider(
    create: (context) => AnnouncementRepository(service: context.read()),
  ),
];
