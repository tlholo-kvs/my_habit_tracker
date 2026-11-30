// Might put this on the calender view, but for now, this will be a simple page that shows the user their todos for the day. This will be a list of todos that the user has created, and the user will be able to mark them as complete or incomplete. The user will also be able to add new todos to the list.

import 'package:flutter/material.dart';

class TodayView extends StatefulWidget {
  const TodayView({super.key});

  @override
  State<TodayView> createState() => _TodayViewState();
}

class _TodayViewState extends State<TodayView> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}