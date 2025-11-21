// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_list_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TaskListStore on _TaskListStore, Store {
  Computed<List<Task>>? _$completedTasksComputed;

  @override
  List<Task> get completedTasks =>
      (_$completedTasksComputed ??= Computed<List<Task>>(
        () => super.completedTasks,
        name: '_TaskListStore.completedTasks',
      )).value;
  Computed<List<Task>>? _$newTasksComputed;

  @override
  List<Task> get newTasks => (_$newTasksComputed ??= Computed<List<Task>>(
    () => super.newTasks,
    name: '_TaskListStore.newTasks',
  )).value;
  Computed<List<Task>>? _$inProgressTasksComputed;

  @override
  List<Task> get inProgressTasks =>
      (_$inProgressTasksComputed ??= Computed<List<Task>>(
        () => super.inProgressTasks,
        name: '_TaskListStore.inProgressTasks',
      )).value;

  late final _$tasksAtom = Atom(name: '_TaskListStore.tasks', context: context);

  @override
  ObservableList<Task> get tasks {
    _$tasksAtom.reportRead();
    return super.tasks;
  }

  @override
  set tasks(ObservableList<Task> value) {
    _$tasksAtom.reportWrite(value, super.tasks, () {
      super.tasks = value;
    });
  }

  late final _$_TaskListStoreActionController = ActionController(
    name: '_TaskListStore',
    context: context,
  );

  @override
  void addTask(Task task) {
    final _$actionInfo = _$_TaskListStoreActionController.startAction(
      name: '_TaskListStore.addTask',
    );
    try {
      return super.addTask(task);
    } finally {
      _$_TaskListStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void deleteTask(Task task) {
    final _$actionInfo = _$_TaskListStoreActionController.startAction(
      name: '_TaskListStore.deleteTask',
    );
    try {
      return super.deleteTask(task);
    } finally {
      _$_TaskListStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateStatus(Task task, TaskStatus newStatus) {
    final _$actionInfo = _$_TaskListStoreActionController.startAction(
      name: '_TaskListStore.updateStatus',
    );
    try {
      return super.updateStatus(task, newStatus);
    } finally {
      _$_TaskListStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
tasks: ${tasks},
completedTasks: ${completedTasks},
newTasks: ${newTasks},
inProgressTasks: ${inProgressTasks}
    ''';
  }
}
