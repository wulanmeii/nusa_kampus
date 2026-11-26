import 'package:flutter/material.dart';

import 'home_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda NusaKampus')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          if (viewModel.isLoading)
            return const Center(child: CircularProgressIndicator());
          if (viewModel.error != null)
            return Center(child: Text('Error: ${viewModel.error}'));

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Kuliah Hari Ini (${viewModel.todayCourses.length})',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (viewModel.todayCourses.isEmpty)
                const Card(
                  child: ListTile(
                    title: Text('Tidak ada jadwal kuliah hari ini'),
                  ),
                )
              else
                ...viewModel.todayCourses.map(
                  (c) => Card(
                    child: ListTile(
                      title: Text(c.name),
                      subtitle: Text('${c.start} - ${c.end} • ${c.room}'),
                    ),
                  ),
                ),
              const SizedBox(height: 20),
              Text(
                'Tugas Belum Selesai (${viewModel.pendingTasks.length})',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (viewModel.pendingTasks.isEmpty)
                const Card(
                  child: ListTile(title: Text('Semua tugas sudah selesai!')),
                )
              else
                ...viewModel.pendingTasks.map(
                  (t) => Card(
                    child: ListTile(
                      title: Text(t.title),
                      subtitle: Text(
                        '${t.courseName} • Tenggat: ${t.due.toString().split(' ')[0]}',
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
