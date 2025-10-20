import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/habits_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitsProvider);
    final notifier = ref.read(habitsProvider.notifier);
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Трекер привычек'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Добавить привычку...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      notifier.addHabit(controller.text);
                      controller.clear();
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child:
                  habits.isEmpty
                      ? const Center(child: Text('Добавь первую привычку!'))
                      : ListView.builder(
                        itemCount: habits.length,
                        itemBuilder: (context, index) {
                          final habit = habits[index];
                          return Card(
                            child: ListTile(
                              leading: Checkbox(
                                value: habit.isCompleted,
                                onChanged: (_) => notifier.toggleHabit(habit),
                              ),
                              title: Text(habit.name),
                              subtitle: Text(
                                'Серия: ${habit.streak} дней подряд',
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => notifier.removeHabit(habit),
                              ),
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
