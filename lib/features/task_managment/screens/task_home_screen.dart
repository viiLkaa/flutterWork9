import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';

import '../models/task.dart';
import '../screens/task_list_screen.dart';
import '../store/task_home/task_home_store.dart';

class TaskHomeScreen extends StatelessWidget {
  const TaskHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeStore = GetIt.I<TaskHomeStore>();

    return Observer(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              _getTitle(homeStore.filter),
              style: const TextStyle(fontSize: 20),
            ),
          ),

          drawer: _buildDrawer(context, homeStore),

          body: TaskListScreen(filter: homeStore.filter),

          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.blueAccent,
            child: const Icon(Icons.add),
            onPressed: () {
              Navigator.pushNamed(context, '/createTask');
            },
          ),
        );
      },
    );
  }

  String _getTitle(TaskStatus? status) {
    if (status == null) return "Все задачи";
    switch (status) {
      case TaskStatus.newTask:
        return "Новые";
      case TaskStatus.inProgress:
        return "В работе";
      case TaskStatus.completed:
        return "Завершённые";
      default:
        return "Все задачи";
    }
  }

  Widget _buildDrawer(BuildContext context, TaskHomeStore store) {
    return Drawer(
      backgroundColor: const Color(0xFF1E1E1E),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.blueAccent,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle, size: 48, color: Colors.white),
                SizedBox(height: 12),
                Text(
                  "Task Tracker",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          _drawerItem(
            title: "Все задачи",
            icon: Icons.list,
            selected: store.filter == null,
            onTap: () {
              store.setFilter(null);
              Navigator.pop(context);
            },
          ),
          _drawerItem(
            title: "Новые",
            icon: Icons.fiber_new,
            selected: store.filter == TaskStatus.newTask,
            onTap: () {
              store.setFilter(TaskStatus.newTask);
              Navigator.pop(context);
            },
          ),
          _drawerItem(
            title: "В работе",
            icon: Icons.work,
            selected: store.filter == TaskStatus.inProgress,
            onTap: () {
              store.setFilter(TaskStatus.inProgress);
              Navigator.pop(context);
            },
          ),
          _drawerItem(
            title: "Завершённые",
            icon: Icons.check_circle,
            selected: store.filter == TaskStatus.completed,
            onTap: () {
              store.setFilter(TaskStatus.completed);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required String title,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: selected ? Colors.blueAccent : Colors.white,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.blueAccent : Colors.white,
          fontSize: 16,
        ),
      ),
      selected: selected,
      onTap: onTap,
    );
  }
}