import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'todo_database.g.dart';

class Todos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  BoolColumn get isDone => boolean().withDefault(Constant(false))();
}

@DriftDatabase(tables: [Todos])
class TodoDatabase extends _$TodoDatabase {
  TodoDatabase([QueryExecutor? executor])
    : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  // возвращает все строки бд
  Future<List<Todo>> getAllTodos() => select(todos).get();

  // добавление туду
  Future<void> insertTodos(String text) =>
      into(todos).insert(TodosCompanion(title: Value(text)));

  // тогл тудушки
  Future<void> toggleTodo(Todo todo) =>
      update(todos).replace(todo.copyWith(isDone: !todo.isDone));

  // удаление туду
  Future<void> deleteTodo(int id) =>
      (delete(todos)..where((tbl) => tbl.id.equals(id))).go();

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'todo_database',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}
