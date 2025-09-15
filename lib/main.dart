import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:todo_app/app/app_config.dart';
import 'package:todo_app/app/todo_app.dart';
import 'package:todo_app/database/todo/todo_database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    final db = TodoDatabase();
    final appConfig = _initAppConfig(db);
    runApp(TodoApp(appConfig: appConfig));
  } catch (e) {
    log('Ошибка инициализации конфига');
  }
}

AppConfig _initAppConfig(TodoDatabase db) => AppConfig(database: db);
