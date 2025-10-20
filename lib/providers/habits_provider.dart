import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/habit.dart';

final habitsProvider = NotifierProvider<HabitListNotifier, List<Habit>>(
  HabitListNotifier.new,
);

class HabitListNotifier extends Notifier<List<Habit>> {
  @override
  List<Habit> build() => [];

  void addHabit(String name) {
    state = [...state, Habit(name: name)];
  }

  void toggleHabit(Habit habit) {
    state = [
      for (final h in state)
        if (h == habit)
          h.copyWith(
            isCompleted: !h.isCompleted,
            streak: !h.isCompleted ? h.streak + 1 : h.streak,
          )
        else
          h,
    ];
  }

  void removeHabit(Habit habit) {
    state = state.where((h) => h != habit).toList();
  }
}
