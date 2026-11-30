//The model for each todo item

class Todo {
  String title;
  int progressPercent;

  bool get isDone => progressPercent == 100;

  set isDone(bool value) {
    progressPercent = value ? 100 : 0;
  }

  Todo({
    required this.title,
    bool isDone = false,
    int progressPercent = 0,
  }) : progressPercent =
           (isDone ? 100 : progressPercent).clamp(0, 100).toInt();

  double progressIndicator() => progressPercent / 100;

  void updateProgress({required bool completed}) {
    final change = completed ? 15 : -15;
    progressPercent = (progressPercent + change).clamp(0, 100).toInt();
  }
}