import 'package:flutter/material.dart';

import 'package:todo_app/app/app_config.dart';
import 'package:todo_app/app/app_initializer.dart';
import 'package:todo_app/features/list/view/list_screen.dart';

class TodoApp extends StatefulWidget {
  const TodoApp({super.key, required this.appConfig});
  final AppConfig appConfig;
  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  @override
  Widget build(BuildContext context) {
    return AppInitializer(
      appConfig: widget.appConfig,
      child: MaterialApp(home: ListScreen()),
    );
  }
}
