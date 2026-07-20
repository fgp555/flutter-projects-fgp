import '../models/todo_model.dart';

/// Abstraction over the storage mechanism used by the repository.
/// Swap this implementation (e.g. for SharedPreferences or SQLite)
/// without touching the domain or presentation layers.
abstract class TodoLocalDataSource {
  Future<List<TodoModel>> getTodos();
  Future<void> saveTodos(List<TodoModel> todos);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  // Seed data mirrors the original app's starting list.
  final List<TodoModel> _storage = [
    const TodoModel(id: '1', title: 'Aprender Flutter'),
    const TodoModel(id: '2', title: 'Hacer ejercicio'),
    const TodoModel(id: '3', title: 'Leer un libro'),
  ];

  @override
  Future<List<TodoModel>> getTodos() async {
    return List.unmodifiable(_storage);
  }

  @override
  Future<void> saveTodos(List<TodoModel> todos) async {
    _storage
      ..clear()
      ..addAll(todos);
  }
}
