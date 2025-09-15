part of 'todo_list_bloc.dart';

sealed class TodoListEvent extends Equatable {
  const TodoListEvent();

  @override
  List<Object> get props => [];
}

class AddTodoEvent extends TodoListEvent {
  final String text;

  const AddTodoEvent({required this.text});

  @override
  List<Object> get props => super.props..add([text]);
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
