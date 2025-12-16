import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/habit.dart';

class StorageService {
  static const _habitsKey = 'habits';

  Future<void> saveHabits(List<Habit> habits) async {
    final prefs = await SharedPreferences.getInstance();
    final habitsJson = habits.map((habit) => habit.toJson()).toList();
    await prefs.setString(_habitsKey, jsonEncode(habitsJson));
  }

  Future<List<Habit>> loadHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final habitsString = prefs.getString(_habitsKey);
    if (habitsString == null) {
      return [];
    }
    final List<dynamic> habitsJson = jsonDecode(habitsString);
    return habitsJson.map((json) => Habit.fromJson(json)).toList();
  }
}

