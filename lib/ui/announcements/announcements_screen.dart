import 'package:flutter/material.dart';

import 'announcements_view_model.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key, required this.viewModel});
  final AnnouncementsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengumuman Kampus')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          if (viewModel.isLoading)
            return const Center(child: CircularProgressIndicator());
          if (viewModel.error != null)
            return Center(child: Text('Error: ${viewModel.error}'));

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: viewModel.announcements.length,
            itemBuilder: (context, index) {
              final item = viewModel.announcements[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.date.toString().split(' ')[0],
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Text(item.content),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
