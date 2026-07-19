import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_datasource.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource localDataSource;

  TodoRepositoryImpl(this.localDataSource);

  @override
  Future<List<Todo>> getTodos() => localDataSource.getTodos();

  @override
  Future<void> addTodo(Todo todo) async {
    final todos = await localDataSource.getTodos();
    todos.add(TodoModel.fromEntity(todo));
    await localDataSource.saveTodos(todos);
  }

  @override
  Future<void> deleteTodo(String id) async {
    final todos = await localDataSource.getTodos();
    todos.removeWhere((t) => t.id == id);
    await localDataSource.saveTodos(todos);
  }

  @override
  Future<void> toggleTodo(String id) async {
    final todos = await localDataSource.getTodos();
    final index = todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      todos[index] = todos[index].copyWith(completed: !todos[index].completed);
    }
    await localDataSource.saveTodos(todos);
  }
}
