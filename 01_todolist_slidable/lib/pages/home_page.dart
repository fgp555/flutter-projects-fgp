import 'package:app/models/todo.dart';
import 'package:app/widgets/add_todo_fab.dart';
import 'package:app/widgets/todo_input_bar.dart';
import 'package:app/widgets/todo_tile.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();

  final List<TodoModel> _todosData = [
    TodoModel(id: '1', title: "Aprender Flutter"),
    TodoModel(id: '2', title: "Hacer ejercicio"),
    TodoModel(id: '3', title: "Leer un libro"),
  ];

  int get _pendingCount => _todosData.where((t) => !t.completed).length;

  void _create() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _todosData.add(
        TodoModel(id: (_todosData.length + 1).toString(), title: text),
      );
    });
    _controller.clear();
    FocusScope.of(context).unfocus();
  }

  void _update(String id, bool value) {
    setState(() {
      final index = _todosData.indexWhere((t) => t.id == id);
      if (index != -1) {
        _todosData[index] = _todosData[index].copyWith(completed: value);
      }
    });
  }

  void _delete(String id) {
    setState(() => _todosData.removeWhere((t) => t.id == id));
  }

  /*   @override
  void initState() {
    super.initState();

    _controller.addListener(() {
      debugPrint(_controller.text);
    });
  } */

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: Text("To Do ($_pendingCount)"),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      floatingActionButton: AddTodoFab(
        controller: _controller,
        onSave: _create,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _todosData.length,
              itemBuilder: (context, index) {
                final item = _todosData[index];
                return TodoTile(
                  key: ValueKey(item.id),
                  todoItem: item,
                  onChanged: (value) => _update(item.id, value ?? false),
                  onDelete: (_) => _delete(item.id),
                );
              },
            ),
          ),

          TodoInputBar(controller: _controller, onSubmit: _create),
        ],
      ),
    );
  }
}
