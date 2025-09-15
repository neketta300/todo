part of 'todo_list_bloc.dart';

sealed class TodoListState extends Equatable {
  const TodoListState();

  @override
  List<Object> get props => [];
}

final class TodoListInitialState extends TodoListState {}

final class TodoLoadingState extends TodoListState {}

final class TodoLoadedState extends TodoListState {
  final List<Todo> todos;

  const TodoLoadedState({required this.todos});

  @override
  List<Object> get props => super.props..addAll(todos);
}

final class TodoErrorState extends TodoListState {
  final String message;

  const TodoErrorState({required this.message});

  @override
  List<Object> get props => super.props..add([message]);
}
