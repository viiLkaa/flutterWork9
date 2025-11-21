import 'package:mobx/mobx.dart';
import '../../models/task.dart';

part 'task_create_store.g.dart';

class TaskCreateStore = _TaskCreateStore with _$TaskCreateStore;

abstract class _TaskCreateStore with Store {
  @observable
  String title = "";

  @observable
  String description = "";

  @observable
  TaskStatus status = TaskStatus.newTask;

  @observable
  String? imageUrl;

  @action
  void setTitle(String value) => title = value;

  @action
  void setDescription(String value) => description = value;

  @action
  void setStatus(TaskStatus value) => status = value;

  @action
  void setImage(String? value) => imageUrl = value;

  Task buildTask() {
    return Task(
      title: title,
      description: description,
      status: status,
      imageUrl: imageUrl,
    );
  }
}