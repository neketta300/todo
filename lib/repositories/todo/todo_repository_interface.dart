import 'package:todo_app/database/todo/todo_database.dart';

abstract interface class TodosRepositoryI {
  // получить полный списсок туду
  Future<List<Todo>> fetchTodos();

  // добавить туду
  Future<void> addTodo(String text);

  // тогл тудушки
  Future<void> toggleTodo(Todo todo);

  // удалить туду
  Future<void> deleteTodo(int id);
}
