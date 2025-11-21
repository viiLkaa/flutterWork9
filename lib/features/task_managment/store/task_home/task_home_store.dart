import 'package:mobx/mobx.dart';
import '../../models/task.dart';

part 'task_home_store.g.dart';

class TaskHomeStore = _TaskHomeStore with _$TaskHomeStore;

abstract class _TaskHomeStore with Store {
  @observable
  int selectedTab = 0;

  @observable
  TaskStatus? filter;

  @action
  void setTab(int index) {
    selectedTab = index;
  }

  @action
  void setFilter(TaskStatus? status) {
    filter = status;
  }
}