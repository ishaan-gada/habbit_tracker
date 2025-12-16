import 'package:flutter/material.dart';
import 'package:habbit_tracker/constants.dart';
import 'package:habbit_tracker/view/habit_detail_screen.dart';
import 'package:habbit_tracker/view_model/habits_view_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<HabitsViewModel>(context, listen: false).initialize();
  }

  void _showAddHabitDialog() {
    final TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: ThemeColors.mauve300.color,
          title: const Text('Add a new habit'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Habit Name',
              labelStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: TextStyle(color: ThemeColors.red.color),
              ),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  Provider.of<HabitsViewModel>(
                    context,
                    listen: false,
                  ).addHabit(controller.text);
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habit Tracker'), centerTitle: true),
      body: Consumer<HabitsViewModel>(
        builder: (context, viewModel, child) {
          return Column(
            children: [
              _buildProgressIndicator(viewModel),
              _buildHabitList(viewModel),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ThemeColors.mauve300.color,
        onPressed: () => _showAddHabitDialog(),
        shape: CircleBorder(
          side: BorderSide(color: ThemeColors.mauve.color, width: 2),
        ),
        elevation: 5,
        child: Icon(Icons.add, color: ThemeColors.black.color, size: 40),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildProgressIndicator(HabitsViewModel viewModel) {
    final double progress = viewModel.totalHabitsCount > 0
        ? viewModel.completedHabitsCount / viewModel.totalHabitsCount
        : 0;
    String message;
    if (progress == 1) {
      message = "Task list annihilated 🥳. High five yourself immediately.";
    } else if (progress == 0) {
      message = "Let's get started!";
    } else {
      message =
          '${viewModel.completedHabitsCount} of ${viewModel.totalHabitsCount} tasks done';
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          LinearProgressIndicator(
            value: progress,
            minHeight: 15,
            borderRadius: BorderRadius.circular(16),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(
              color: ThemeColors.mauve900.color,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildHabitList(HabitsViewModel viewModel) {
    return Expanded(
      child: ListView.builder(
        itemCount: viewModel.allHabits.length,
        itemBuilder: (context, index) {
          final habit = viewModel.allHabits[index];
          final isDone = habit.isCompleted;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: ThemeColors.mauve300.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ThemeColors.mauve700.color),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 20, right: 15),
                title: Text(
                  habit.name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                trailing: Checkbox(
                  value: isDone,
                  onChanged: (bool? value) {
                    viewModel.toggleHabitDone(habit.id);
                  },
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => HabitDetailScreen(habit: habit),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
