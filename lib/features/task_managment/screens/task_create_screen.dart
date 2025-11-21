import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';

import '../store/task_create/task_create_store.dart';
import '../models/task.dart';

class TaskCreateScreen extends StatelessWidget {
  const TaskCreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = GetIt.I<TaskCreateStore>();

    return Scaffold(
      appBar: AppBar(title: const Text("Создать задачу")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Observer(
          builder: (_) {
            return Column(
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: "Название"),
                  onChanged: store.setTitle,
                ),
                const SizedBox(height: 10),
                TextField(
                  decoration: const InputDecoration(labelText: "Описание"),
                  onChanged: store.setDescription,
                  maxLines: 3,
                ),
                const SizedBox(height: 20),

                DropdownButton<TaskStatus>(
                  value: store.status,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: TaskStatus.newTask,
                      child: Text("Новая"),
                    ),
                    DropdownMenuItem(
                      value: TaskStatus.inProgress,
                      child: Text("В работе"),
                    ),
                    DropdownMenuItem(
                      value: TaskStatus.completed,
                      child: Text("Готовая"),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) store.setStatus(value);
                  },
                ),

                const Spacer(),

                ElevatedButton(
                  onPressed: () {
                    final task = store.buildTask();
                    Navigator.pop(context, task);
                  },
                  child: const Text("Создать"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}