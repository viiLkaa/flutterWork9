// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_create_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TaskCreateStore on _TaskCreateStore, Store {
  late final _$titleAtom = Atom(
    name: '_TaskCreateStore.title',
    context: context,
  );

  @override
  String get title {
    _$titleAtom.reportRead();
    return super.title;
  }

  @override
  set title(String value) {
    _$titleAtom.reportWrite(value, super.title, () {
      super.title = value;
    });
  }

  late final _$descriptionAtom = Atom(
    name: '_TaskCreateStore.description',
    context: context,
  );

  @override
  String get description {
    _$descriptionAtom.reportRead();
    return super.description;
  }

  @override
  set description(String value) {
    _$descriptionAtom.reportWrite(value, super.description, () {
      super.description = value;
    });
  }

  late final _$statusAtom = Atom(
    name: '_TaskCreateStore.status',
    context: context,
  );

  @override
  TaskStatus get status {
    _$statusAtom.reportRead();
    return super.status;
  }

  @override
  set status(TaskStatus value) {
    _$statusAtom.reportWrite(value, super.status, () {
      super.status = value;
    });
  }

  late final _$imageUrlAtom = Atom(
    name: '_TaskCreateStore.imageUrl',
    context: context,
  );

  @override
  String? get imageUrl {
    _$imageUrlAtom.reportRead();
    return super.imageUrl;
  }

  @override
  set imageUrl(String? value) {
    _$imageUrlAtom.reportWrite(value, super.imageUrl, () {
      super.imageUrl = value;
    });
  }

  late final _$_TaskCreateStoreActionController = ActionController(
    name: '_TaskCreateStore',
    context: context,
  );

  @override
  void setTitle(String value) {
    final _$actionInfo = _$_TaskCreateStoreActionController.startAction(
      name: '_TaskCreateStore.setTitle',
    );
    try {
      return super.setTitle(value);
    } finally {
      _$_TaskCreateStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDescription(String value) {
    final _$actionInfo = _$_TaskCreateStoreActionController.startAction(
      name: '_TaskCreateStore.setDescription',
    );
    try {
      return super.setDescription(value);
    } finally {
      _$_TaskCreateStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setStatus(TaskStatus value) {
    final _$actionInfo = _$_TaskCreateStoreActionController.startAction(
      name: '_TaskCreateStore.setStatus',
    );
    try {
      return super.setStatus(value);
    } finally {
      _$_TaskCreateStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setImage(String? value) {
    final _$actionInfo = _$_TaskCreateStoreActionController.startAction(
      name: '_TaskCreateStore.setImage',
    );
    try {
      return super.setImage(value);
    } finally {
      _$_TaskCreateStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
title: ${title},
description: ${description},
status: ${status},
imageUrl: ${imageUrl}
    ''';
  }
}
