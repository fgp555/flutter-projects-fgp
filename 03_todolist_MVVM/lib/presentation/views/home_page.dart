import 'package:flutter/material.dart';

import '../viewmodels/todo_viewmodel.dart';
import '../widgets/add_todo_dialog.dart';
import '../widgets/todo_tile.dart';

class HomePage extends StatefulWidget {
  final TodoViewModel viewModel;

  const HomePage({super.key, required this.viewModel});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadTodos();
  }

  void _openAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AddTodoDialog(
        onSave: (title) => widget.viewModel.addTodo(title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: const Text("To Do"),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        onPressed: _openAddDialog,
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) {
          final vm = widget.viewModel;

          if (vm.state == TodoViewState.loading && vm.todos.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.state == TodoViewState.error) {
            return Center(child: Text('Error: ${vm.errorMessage}'));
          }

          if (vm.todos.isEmpty) {
            return const Center(child: Text('No hay tareas todavía'));
          }

          return ListView.builder(
            itemCount: vm.todos.length,
            itemBuilder: (context, index) {
              final todo = vm.todos[index];
              return TodoTile(
                todo: todo,
                onChanged: (_) => vm.toggleTodo(todo.id),
                onDelete: (_) => vm.deleteTodo(todo.id),
              );
            },
          );
        },
      ),
    );
  }
}
