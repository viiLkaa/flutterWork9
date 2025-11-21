// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_home_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TaskHomeStore on _TaskHomeStore, Store {
  late final _$selectedTabAtom = Atom(
    name: '_TaskHomeStore.selectedTab',
    context: context,
  );

  @override
  int get selectedTab {
    _$selectedTabAtom.reportRead();
    return super.selectedTab;
  }

  @override
  set selectedTab(int value) {
    _$selectedTabAtom.reportWrite(value, super.selectedTab, () {
      super.selectedTab = value;
    });
  }

  late final _$filterAtom = Atom(
    name: '_TaskHomeStore.filter',
    context: context,
  );

  @override
  TaskStatus? get filter {
    _$filterAtom.reportRead();
    return super.filter;
  }

  @override
  set filter(TaskStatus? value) {
    _$filterAtom.reportWrite(value, super.filter, () {
      super.filter = value;
    });
  }

  late final _$_TaskHomeStoreActionController = ActionController(
    name: '_TaskHomeStore',
    context: context,
  );

  @override
  void setTab(int index) {
    final _$actionInfo = _$_TaskHomeStoreActionController.startAction(
      name: '_TaskHomeStore.setTab',
    );
    try {
      return super.setTab(index);
    } finally {
      _$_TaskHomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFilter(TaskStatus? status) {
    final _$actionInfo = _$_TaskHomeStoreActionController.startAction(
      name: '_TaskHomeStore.setFilter',
    );
    try {
      return super.setFilter(status);
    } finally {
      _$_TaskHomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
selectedTab: ${selectedTab},
filter: ${filter}
    ''';
  }
}
