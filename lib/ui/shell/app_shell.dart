import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/task_repository.dart';
import '../announcements/announcements_screen.dart';
import '../announcements/announcements_view_model.dart';
import '../home/home_screen.dart';
import '../home/home_view_model.dart';
import '../schedule/schedule_screen.dart';
import '../schedule/schedule_view_model.dart';
import '../tasks/tasks_screen.dart';
import '../tasks/tasks_view_model.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  late final HomeViewModel _home = HomeViewModel(
    scheduleRepository: context.read(),
    taskRepository: context.read(),
  );
  late final ScheduleViewModel _schedule = ScheduleViewModel(
    repository: context.read(),
  );
  late final TasksViewModel _tasks = TasksViewModel(repository: context.read());
  late final AnnouncementsViewModel _announcements = AnnouncementsViewModel(
    repository: context.read(),
  );

  @override
  void dispose() {
    _home.dispose();
    _schedule.dispose();
    _tasks.dispose();
    _announcements.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final taskRepo = context.watch<TaskRepository>();
    final pendingCount = taskRepo.tasks.where((t) => !t.done).length;

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(viewModel: _home),
          ScheduleScreen(viewModel: _schedule),
          TasksScreen(viewModel: _tasks),
          AnnouncementsScreen(viewModel: _announcements),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
          const NavigationDestination(
            icon: Icon(Icons.calendar_today),
            label: 'Jadwal',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: pendingCount > 0,
              label: Text('$pendingCount'),
              child: const Icon(Icons.check_box),
            ),
            label: 'Tugas',
          ),
          const NavigationDestination(
            icon: Icon(Icons.campaign),
            label: 'Pengumuman',
          ),
        ],
      ),
    );
  }
}
