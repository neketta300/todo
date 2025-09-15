import 'package:todo_app/database/todo/todo_database.dart';
import 'package:todo_app/repositories/todo/todo_repository_interface.dart';

class TodoRepository implements TodoRepositoryI {
  final TodoDatabase db;
  TodoRepository(this.db);

  @override
  Future<void> addTodo(String text) => db.insertTodos(text);

  @override
  Future<void> deleteTodo(int id) => db.deleteTodo(id);

  @override
  Future<List<Todo>> fetchTodos() => db.getAllTodos();

  @override
  Future<void> toggleTodo(Todo todo) => db.toggleTodo(todo);
}
