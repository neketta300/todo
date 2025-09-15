import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/app/app_config.dart';
import 'package:todo_app/repositories/todo/todo_repository.dart';
import 'package:todo_app/repositories/todo/todo_repository_interface.dart';

import '../features/list/bloc/bloc/todo_list_bloc.dart';

class AppInitializer extends StatelessWidget {
  const AppInitializer({
    super.key,
    required this.child,
    required this.appConfig,
  });

  final Widget child;
  final AppConfig appConfig;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<TodoRepositoryI>(
      create: (BuildContext context) => TodoRepository(appConfig.database),
      child: BlocProvider(
        create: (context) =>
            TodoListBloc(todoRepository: context.read<TodoRepositoryI>()),
        child: child,
      ),
    );
  }
}
