import 'package:flutter/material.dart';
import 'package:my_habit_tracker/models/todo.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key, required this.todos});

  final List<Todo> todos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: todos.isEmpty
          ? const Center(child: Text('No todo items to show.'))
          : ListView.separated(
              itemCount: todos.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final todo = todos[index];
                return ListTile(
                  leading: Icon(
                    todo.isDone
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                  ),
                  title: Text(todo.title),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: LinearProgressIndicator(
                      value: todo.progressIndicator(),
                    ),
                  ),
                  trailing: Text('${todo.progressPercent}%'),
                );
              },
            ),
    );
  }
}
