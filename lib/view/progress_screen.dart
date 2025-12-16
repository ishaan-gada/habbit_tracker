import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:habbit_tracker/constants.dart';
import 'package:habbit_tracker/view/habit_detail_screen.dart';
import 'package:habbit_tracker/view_model/habits_view_model.dart';
import 'package:provider/provider.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final ConfettiController _confettiController = ConfettiController(
    duration: const Duration(seconds: 5),
  );
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress'), centerTitle: true),
      body: Consumer<HabitsViewModel>(
        builder: (context, viewModel, child) {
          final totalHabits = viewModel.totalHabitsCount;
          final completedHabits = viewModel.completedHabitsCount;
          final allCompleted =
              totalHabits > 0 && completedHabits == totalHabits;
          final progress = totalHabits > 0
              ? completedHabits / totalHabits
              : 0.0;
          if (allCompleted) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _showSuccessDialogue(context);
            });
          }
          return Column(
            children: [
              const SizedBox(height: 20),
              Center(
                child: SizedBox(
                  width: 200,
                  height: 200,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 200,
                        height: 200,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 20,
                          strokeCap: StrokeCap.round,
                          backgroundColor: ThemeColors.mauve300.color,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            ThemeColors.mauve700.color,
                          ),
                        ),
                      ),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: ThemeColors.mauve900.color,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Today\'s Progress',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: ThemeColors.mauve900.color,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '$completedHabits / $totalHabits habits completed',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              Text(
                allCompleted
                    ? "Congratulations on a great day!🥳"
                    : 'Habits to be done:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: viewModel.incompleteHabits.length,
                  itemBuilder: (context, index) {
                    final habit = viewModel.incompleteHabits[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 5,
                        horizontal: 5,
                      ),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: ThemeColors.mauve300.color,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: ThemeColors.mauve700.color),
                        ),
                        child: ListTile(
                          title: Center(
                            child: Text(
                              habit.name,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    HabitDetailScreen(habit: habit),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showSuccessDialogue(BuildContext context) {
    // Play the confetti animation when the dialog is shown
    _confettiController.play();

    showDialog(
      context: context,
      barrierDismissible: true, // Allow dismissal by tapping outside
      builder: (BuildContext context) {
        return Stack(
          alignment: Alignment.topCenter,
          children: [
            // Confetti Widget positioned behind the dialog
            ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality:
                  BlastDirectionality.explosive, // All directions
              shouldLoop: false,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
              ],
              // Optionally customize the particle shape and size
              particleDrag: 0.05,
              emissionFrequency: 0.05,
              numberOfParticles: 50,
              gravity: 0.05,
            ),

            // Custom Dialog Content
            Dialog(
              backgroundColor: Colors.transparent,
              elevation: 0,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(25), // Rounded square
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.check_circle,
                      color: ThemeColors.mauve700.color,
                      size: 60,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'All Habits Conquered!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "You're basically a productivity wizard! Now, go forth and conquer... or just take a well-earned nap.",
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ThemeColors.mauve700.color,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Awesome!',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    ).then((_) {
      _confettiController.stop();
    });
  }
}
