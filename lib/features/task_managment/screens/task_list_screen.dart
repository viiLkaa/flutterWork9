import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';

import '../models/task.dart';
import '../store/task_list/task_list_store.dart';

class TaskListScreen extends StatelessWidget {
  final TaskStatus? filter;

  const TaskListScreen({super.key, this.filter});

  @override
  Widget build(BuildContext context) {
    final listStore = GetIt.I<TaskListStore>();

    return Observer(
      builder: (_) {
        final tasks = filter == null
            ? listStore.tasks
            : listStore.tasks.where((t) => t.status == filter).toList();

        if (tasks.isEmpty) {
          return _emptyListView();
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tasks.length,
          itemBuilder: (_, index) {
            final task = tasks[index];
            return _taskCard(context, task, listStore);
          },
        );
      },
    );
  }

  Widget _emptyListView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 80, color: Colors.grey[600]),
          const SizedBox(height: 16),
          Text(
            "Задачи не найдены",
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 18,
            ),
          )
        ],
      ),
    );
  }

  Widget _taskCard(
      BuildContext context, Task task, TaskListStore store) {
    return Card(
      color: const Color(0xFF2E2E2E),
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: Text(
          task.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        subtitle: Text(
          task.description,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        trailing: PopupMenuButton<String>(
          color: const Color(0xFF3A3A3A),
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onSelected: (value) {
            switch (value) {
              case "new":
                store.updateStatus(task, TaskStatus.newTask);
                break;
              case "progress":
                store.updateStatus(task, TaskStatus.inProgress);
                break;
              case "done":
                store.updateStatus(task, TaskStatus.completed);
                break;
              case "delete":
                store.deleteTask(task);
                break;
            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem(
              value: "new",
              child: Text("Перевести в: Новая"),
            ),
            PopupMenuItem(
              value: "progress",
              child: Text("Перевести в: В работе"),
            ),
            PopupMenuItem(
              value: "done",
              child: Text("Перевести в: Готовая"),
            ),
            PopupMenuItem(
              value: "delete",
              child: Text("Удалить задачу"),
            ),
          ],
        ),
      ),
    );
  }
}