import 'package:flutter/material.dart';
import 'package:habbit_tracker/constants.dart';
import 'package:habbit_tracker/model/habit.dart';
import 'package:habbit_tracker/view_model/habits_view_model.dart';
import 'package:provider/provider.dart';

class HabitDetailScreen extends StatelessWidget {
  final Habit habit;

  const HabitDetailScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FutureBuilder<List<bool>>(
              future: Provider.of<HabitsViewModel>(
                context,
                listen: false,
              ).get7DayHistory(habit.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Error loading history'));
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      habit.name,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: ThemeColors.mauve700.color,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (habit.isCompleted) ...[
                      Text(
                        'Congratulations!',
                        style: TextStyle(
                          fontSize: 20,
                          color: ThemeColors.mauve500.color,
                        ),
                      ),
                      Icon(
                        Icons.check_circle,
                        color: ThemeColors.mauve500.color,
                        size: 50,
                      ),
                    ] else ...[
                      Icon(Icons.cancel, color: Colors.red, size: 50),
                      Text(
                        'Task not completed today.',
                        style: TextStyle(fontSize: 20, color: Colors.red),
                      ),
                    ],
                    const SizedBox(height: 20),
                    Text(
                      '7-Day History',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: ThemeColors.mauve700.color,
                      ),
                    ),
                    const SizedBox(height: 10),
                    FutureBuilder<List<bool>>(
                      future: Provider.of<HabitsViewModel>(
                        context,
                        listen: false,
                      ).get7DayHistory(habit.id),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (snapshot.hasError) {
                          return const Center(
                            child: Text('Error loading history'),
                          );
                        }
                        final history = snapshot.data ?? [];
                        return SizedBox(
                          height: MediaQuery.of(context).size.height * 0.1,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: List.generate(7, (index) {
                              final date = DateTime.now().subtract(
                                Duration(days: 7 - index),
                              );
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: ThemeColors.mauve300.color,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    spacing: 5,
                                    children: [
                                      Text(
                                        '${date.month}/${date.day}',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Icon(
                                        history.length > index && history[index]
                                            ? Icons.check_circle
                                            : Icons.cancel,
                                        color:
                                            history.length > index &&
                                                history[index]
                                            ? Colors.green
                                            : Colors.red,
                                        size: 30,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
