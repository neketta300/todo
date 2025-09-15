import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app/database/todo/todo_database.dart';
import 'package:todo_app/repositories/todo/todo_repository_interface.dart';

part 'todo_list_event.dart';
part 'todo_list_state.dart';

class TodoListBloc extends Bloc<TodoListEvent, TodoListState> {
  final TodoRepositoryI _todoRepository;

  TodoListBloc({required TodoRepositoryI todoRepository})
    : _todoRepository = todoRepository,
      super(TodoListInitialState()) {
    on<LoadTodoEvent>((event, emit) async {
      try {
        emit(TodoLoadingState());
        final todos = await _todoRepository.fetchTodos();
        emit(TodoLoadedState(todos: todos));
      } catch (e) {
        emit(TodoErrorState(message: 'Ошибка загрузки'));
      }
    });
    on<ToggleTodoEvent>((event, emit) async {
      final currentState = state;
      if (currentState is TodoLoadedState) {
        final todo = currentState.todos[event.index];
        await _todoRepository.toggleTodo(todo);
        add(LoadTodoEvent());
      }
    });
    on<DeleteTodoEvent>((event, emit) async {
      final currentState = state;
      if (currentState is TodoLoadedState) {
        final todo = currentState.todos[event.index];
        await _todoRepository.deleteTodo(todo.id);
        add(LoadTodoEvent());
      }
    });

    on<AddTodoEvent>((event, emit) async {
      await _todoRepository.addTodo(event.text);
      add(LoadTodoEvent());
    });
  }
}
