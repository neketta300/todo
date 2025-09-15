import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/features/list/bloc/bloc/todo_list_bloc.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  bool isChecked = false;

  @override
  void initState() {
    super.initState();
    context.read<TodoListBloc>().add(LoadTodoEvent());
  }

  void _showDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Новая задача'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: 'Введите название'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                context.read<TodoListBloc>().add(AddTodoEvent(text: text));
              }
              Navigator.pop(context);
            },
            child: const Text('Добавить'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Список задач'), centerTitle: true),
      body: BlocBuilder<TodoListBloc, TodoListState>(
        builder: (context, state) {
          if (state is TodoListInitialState ||
              (state is TodoLoadedState && state.todos.isEmpty)) {
            return Center(child: Text('Добавьте тудушку'));
          }
          if (state is TodoErrorState) {
            return Center(child: Text('Ошибка: ${state.message}'));
          }
          if (state is TodoLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is TodoLoadedState) {
            return ListView.builder(
              itemCount: state.todos.length,
              itemBuilder: (context, index) {
                final todo = state.todos[index];
                return ListTile(
                  title: Text(todo.title),
                  leading: Checkbox(
                    value: todo.isDone,
                    onChanged: (_) {
                      context.read<TodoListBloc>().add(
                        ToggleTodoEvent(index: index),
                      );
                    },
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      context.read<TodoListBloc>().add(
                        DeleteTodoEvent(index: index),
                      );
                    },
                    icon: const Icon(Icons.delete),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showDialog,
        tooltip: 'Добавить задачу',
        child: const Icon(Icons.add),
      ),
    );
  }
}
