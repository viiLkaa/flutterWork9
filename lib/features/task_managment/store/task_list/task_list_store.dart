import 'package:mobx/mobx.dart';
import '../../models/task.dart';

part 'task_list_store.g.dart';
class TaskListStore = _TaskListStore with _$TaskListStore;

abstract class _TaskListStore with Store {
  @observable
  ObservableList<Task> tasks = ObservableList.of([]);
  @action
  void addTask(Task task) {
    tasks.add(task);
  }
  @action
  void deleteTask(Task task) {
    tasks.remove(task);
  }

  @action
  void updateStatus(Task task, TaskStatus newStatus) {
    final index = tasks.indexOf(task);
    if (index != -1) {
      tasks[index].status = newStatus;
      tasks = ObservableList.of(tasks);
    }
  }

  @computed
  List<Task> get completedTasks =>
      tasks.where((t) => t.status == TaskStatus.completed).toList();

  @computed
  List<Task> get newTasks =>
      tasks.where((t) => t.status == TaskStatus.newTask).toList();

  @computed
  List<Task> get inProgressTasks =>
      tasks.where((t) => t.status == TaskStatus.inProgress).toList();
}