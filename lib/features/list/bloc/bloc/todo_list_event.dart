part of 'todo_list_bloc.dart';

sealed class TodoListEvent extends Equatable {
  const TodoListEvent();

  @override
  List<Object> get props => [];
}

class LoadTodoEvent extends TodoListEvent {}

class ToggleTodoEvent extends TodoListEvent {
  final int index;

  const ToggleTodoEvent({required this.index});

  @override
  List<Object> get props => super.props..add([index]);
}

class DeleteTodoEvent extends TodoListEvent {
  final int index;

  const DeleteTodoEvent({required this.index});

  @override
  List<Object> get props => super.props..add([index]);
}
