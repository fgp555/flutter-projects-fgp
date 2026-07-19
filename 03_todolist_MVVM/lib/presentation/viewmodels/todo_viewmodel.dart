import 'package:flutter/foundation.dart';

import '../../domain/entities/todo.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/delete_todo.dart';
import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/toggle_todo.dart';

enum TodoViewState { idle, loading, error }

/// MVVM ViewModel: exposes state to the View and delegates all
/// business logic to use cases. Contains no Flutter widget code.
class TodoViewModel extends ChangeNotifier {
  final GetTodos _getTodos;
  final AddTodo _addTodo;
  final DeleteTodo _deleteTodo;
  final ToggleTodo _toggleTodo;

  TodoViewModel({
    required GetTodos getTodos,
    required AddTodo addTodo,
    required DeleteTodo deleteTodo,
    required ToggleTodo toggleTodo,
  })  : _getTodos = getTodos,
        _addTodo = addTodo,
        _deleteTodo = deleteTodo,
        _toggleTodo = toggleTodo;

  List<Todo> _todos = [];
  List<Todo> get todos => _todos;

  TodoViewState _state = TodoViewState.idle;
  TodoViewState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadTodos() async {
    _state = TodoViewState.loading;
    notifyListeners();
    try {
      _todos = await _getTodos();
      _state = TodoViewState.idle;
    } catch (e) {
      _state = TodoViewState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> addTodo(String title) async {
    if (title.trim().isEmpty) return;
    await _addTodo(title.trim());
    await loadTodos();
  }

  Future<void> deleteTodo(String id) async {
    await _deleteTodo(id);
    await loadTodos();
  }

  Future<void> toggleTodo(String id) async {
    await _toggleTodo(id);
    await loadTodos();
  }
}
