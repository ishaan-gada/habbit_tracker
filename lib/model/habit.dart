class Habit {
  String id;
  String name;
  DateTime creationDate;
  bool isCompleted;

  Habit({
    required this.id,
    required this.name,
    required this.creationDate,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'creationDate': creationDate.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'],
      name: json['name'],
      creationDate: DateTime.parse(json['creationDate']),
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}
