import 'package:flutter/material.dart';

import 'tasks_view_model.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key, required this.viewModel});
  final TasksViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas')),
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
                'Belum Selesai',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              ...viewModel.pendingTasks.map(
                (t) => CheckboxListTile(
                  value: t.done,
                  title: Text(t.title),
                  subtitle: Text(t.courseName),
                  onChanged: (_) => viewModel.toggle(t),
                ),
              ),
              const Divider(height: 32),
              Text('Selesai', style: Theme.of(context).textTheme.titleMedium),
              ...viewModel.completedTasks.map(
                (t) => CheckboxListTile(
                  value: t.done,
                  title: Text(
                    t.title,
                    style: const TextStyle(
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  subtitle: Text(t.courseName),
                  onChanged: (_) => viewModel.toggle(t),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
