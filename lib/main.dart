import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/database/todo/todo_database.dart';
import 'package:todo_app/repositories/todo/todo_repository.dart';
import 'features/list/bloc/bloc/todo_list_bloc.dart';
import 'features/list/view/view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    var database = TodoDatabase();
    var todoRepository = TodoRepository(database);

    return MaterialApp(
      home: BlocProvider(
        create: (_) => TodoListBloc(todoRepository: todoRepository),
        child: const ListScreen(),
      ),
    );
  }
}
