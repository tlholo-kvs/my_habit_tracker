import 'package:flutter_test/flutter_test.dart';
import 'package:my_habit_tracker/models/todo.dart';

void main() {
  group('Todo progress', () {
    test('updates progress in 15-point steps and returns a fraction', () {
      final todo = Todo(title: 'Read');

      todo.updateProgress(completed: true);
      expect(todo.progressPercent, 15);
      expect(todo.progressIndicator(), 0.15);

      todo.updateProgress(completed: true);
      expect(todo.progressPercent, 30);
    });

    test('bounds progress and derives completion from 100%', () {
      final todo = Todo(title: 'Read', progressPercent: 90);

      todo.updateProgress(completed: true);
      expect(todo.progressPercent, 100);
      expect(todo.isDone, isTrue);

      todo.updateProgress(completed: true);
      expect(todo.progressPercent, 100);

      todo.updateProgress(completed: false);
      expect(todo.progressPercent, 85);
      expect(todo.isDone, isFalse);
    });

    test('does not allow undoing progress below zero', () {
      final todo = Todo(title: 'Read');

      todo.updateProgress(completed: false);

      expect(todo.progressPercent, 0);
      expect(todo.progressIndicator(), 0);
    });
  });
}
