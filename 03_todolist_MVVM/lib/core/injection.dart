import '../data/datasources/todo_local_datasource.dart';
import '../data/repositories/todo_repository_impl.dart';
import '../domain/repositories/todo_repository.dart';
import '../domain/usecases/add_todo.dart';
import '../domain/usecases/delete_todo.dart';
import '../domain/usecases/get_todos.dart';
import '../domain/usecases/toggle_todo.dart';
import '../presentation/viewmodels/todo_viewmodel.dart';

/// Manual dependency injection (composition root).
/// For larger apps, swap this for get_it or riverpod.
class Injection {
  static TodoViewModel buildTodoViewModel() {
    final TodoLocalDataSource localDataSource = TodoLocalDataSourceImpl();
    final TodoRepository repository = TodoRepositoryImpl(localDataSource);

    return TodoViewModel(
      getTodos: GetTodos(repository),
      addTodo: AddTodo(repository),
      deleteTodo: DeleteTodo(repository),
      toggleTodo: ToggleTodo(repository),
    );
  }
}
