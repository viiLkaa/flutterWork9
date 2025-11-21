import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'features/task_managment/store/task_home/task_home_store.dart';
import 'features/task_managment/store/task_list/task_list_store.dart';
import 'features/task_managment/store/task_create/task_create_store.dart';

import 'features/task_managment/screens/task_home_screen.dart';

void main() {
  GetIt.I.registerSingleton<TaskCreateStore>(TaskCreateStore());
  GetIt.I.registerSingleton<TaskHomeStore>(TaskHomeStore());
  GetIt.I.registerSingleton<TaskListStore>(TaskListStore());

  runApp(const TaskTrackerApp());




}

class TaskTrackerApp extends StatelessWidget {
  const TaskTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Tracker',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xFF2E2E2E),
        appBarTheme: AppBarTheme(
          color: Color(0xFF1F1F1F),
          elevation: 1,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.blueAccent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF3A3A3A),
          border: OutlineInputBorder(),
          labelStyle: TextStyle(color: Colors.white70),
        ),
      ),
      home: TaskHomeScreen(),
    );
  }
}