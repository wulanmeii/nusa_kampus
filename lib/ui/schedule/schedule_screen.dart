import 'package:flutter/material.dart';

import 'schedule_view_model.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key, required this.viewModel});
  final ScheduleViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Kuliah')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          if (viewModel.isLoading)
            return const Center(child: CircularProgressIndicator());
          if (viewModel.error != null)
            return Center(child: Text('Error: ${viewModel.error}'));

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 1, label: Text('Sen')),
                    ButtonSegment(value: 2, label: Text('Sel')),
                    ButtonSegment(value: 3, label: Text('Rab')),
                    ButtonSegment(value: 4, label: Text('Kam')),
                    ButtonSegment(value: 5, label: Text('Jum')),
                  ],
                  selected: {viewModel.selectedDay},
                  onSelectionChanged: (set) => viewModel.selectDay(set.first),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: viewModel.filteredCourses
                      .map(
                        (c) => Card(
                          child: ListTile(
                            title: Text(c.name),
                            subtitle: Text('${c.start} - ${c.end} • ${c.room}'),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
