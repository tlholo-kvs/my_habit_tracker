import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_habit_tracker/models/todo.dart';
import 'package:my_habit_tracker/screens/progress_view.dart';

void main() {
  testWidgets('shows todo title and progress from its model', (tester) async {
    final todo = Todo(title: 'Read a book', progressPercent: 45);

    await tester.pumpWidget(
      MaterialApp(home: ProgressPage(todos: [todo])),
    );

    expect(find.text('Read a book'), findsOneWidget);
    expect(find.text('45%'), findsOneWidget);
    expect(
      tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      ).value,
      0.45,
    );
  });

  testWidgets('shows an empty state when no todos are provided', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProgressPage(todos: [])),
    );

    expect(find.text('No todo items to show.'), findsOneWidget);
  });
}
