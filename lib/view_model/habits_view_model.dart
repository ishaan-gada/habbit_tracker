import 'package:flutter/material.dart';
import 'package:habbit_tracker/model/habit.dart';
import 'package:habbit_tracker/service/storage_service.dart';
import 'package:uuid/uuid.dart';

class HabitsViewModel extends ChangeNotifier {
  final StorageService _storageService = StorageService();
  final Uuid _uuid = Uuid();

  List<Habit> _allHabits = [];

  List<Habit> get allHabits => _allHabits;

  int get totalHabitsCount => _allHabits.length;
  int get completedHabitsCount => _allHabits.where((habit) => habit.isCompleted).length;

  List<Habit> get incompleteHabits {
    return _allHabits.where((habit) => !habit.isCompleted).toList();
  }

  Future<void> initialize() async {
    _allHabits = await _storageService.loadHabits();
    final today = DateTime.now();
    for (var habit in _allHabits) {
      if (habit.creationDate.day != today.day ||
          habit.creationDate.month != today.month ||
          habit.creationDate.year != today.year) {
        habit.isCompleted = false;
      }
    }
    await _storageService.saveHabits(_allHabits);
    notifyListeners();
  }

  Future<void> addHabit(String name) async {
    final newHabit = Habit(
      id: _uuid.v4(),
      name: name,
      creationDate: DateTime.now(),
    );
    _allHabits.add(newHabit);
    await _storageService.saveHabits(_allHabits);
    notifyListeners();
  }

  Future<void> toggleHabitDone(String habitId) async {
    final habitIndex = _allHabits.indexWhere((habit) => habit.id == habitId);
    if (habitIndex != -1) {
      _allHabits[habitIndex].isCompleted = !_allHabits[habitIndex].isCompleted;
      await _storageService.saveHabits(_allHabits);
      notifyListeners();
    }
  }

  Future<List<bool>> get7DayHistory(String habitId) async {
    // This method might need adjustments depending on how historical data is stored.
    // For now, it will return a list of false values.
    return List.generate(7, (index) => false);
  }
}
