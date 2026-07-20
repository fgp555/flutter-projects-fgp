import '../entities/todo.dart';

/// Contract defined by the domain layer.
/// The data layer must implement this — dependency points inward.
abstract class TodoRepository {
  Future<List<Todo>> getTodos();
  Future<void> addTodo(Todo todo);
  Future<void> deleteTodo(String id);
  Future<void> toggleTodo(String id);
}
