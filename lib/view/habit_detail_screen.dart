import 'package:flutter/material.dart';
import 'package:habbit_tracker/model/habit.dart';
import 'package:habbit_tracker/view_model/habits_view_model.dart';
import 'package:provider/provider.dart';

class HabitDetailScreen extends StatelessWidget {
  final Habit habit;

  const HabitDetailScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(habit.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '7-Day History',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            FutureBuilder<List<bool>>(
              future: Provider.of<HabitsViewModel>(context, listen: false)
                  .get7DayHistory(habit.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Error loading history'));
                }
                final history = snapshot.data ?? [];
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(7, (index) {
                    final date = DateTime.now().subtract(Duration(days: 6 - index));
                    return Column(
                      children: [
                        Text(
                          '${date.month}/${date.day}',
                          style: const TextStyle(fontSize: 12),
                        ),
                        Icon(
                          history.length > index && history[index]
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: history.length > index && history[index]
                              ? Colors.green
                              : Colors.red,
                        ),
                      ],
                    );
                  }),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
