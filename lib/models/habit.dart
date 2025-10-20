class Habit {
  final String name;
  final bool isCompleted;
  final int streak;

  Habit({required this.name, this.isCompleted = false, this.streak = 0});

  Habit copyWith({String? name, bool? isCompleted, int? streak}) {
    return Habit(
      name: name ?? this.name,
      isCompleted: isCompleted ?? this.isCompleted,
      streak: streak ?? this.streak,
    );
  }
}
