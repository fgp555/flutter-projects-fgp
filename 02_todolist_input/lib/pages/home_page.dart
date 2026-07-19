import 'package:flutter/material.dart';

import '../models/todo.dart';
import '../widgets/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();

  final List<Todo> _todos = [
    Todo(id: '1', title: "Aprender Flutter"),
    Todo(id: '2', title: "Hacer ejercicio"),
    Todo(id: '3', title: "Leer un libro"),
  ];

  int get _pendingCount => _todos.where((t) => !t.completed).length;

  void _addTodo() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _todos.add(Todo(id: DateTime.now().microsecondsSinceEpoch.toString(), title: text));
    });

    _controller.clear();
    FocusScope.of(context).unfocus();
  }

  void _deleteTodo(String id) {
    setState(() => _todos.removeWhere((t) => t.id == id));
  }

  void _toggleTodo(String id, bool value) {
    setState(() {
      final index = _todos.indexWhere((t) => t.id == id);
      if (index != -1) {
        _todos[index] = _todos[index].copyWith(completed: value);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: Text("To Do ($_pendingCount)"),
        backgroundColor: theme.colorScheme.surface,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                final todo = _todos[index];
                return TodoTile(
                  key: ValueKey(todo.id),
                  todo: todo,
                  onChanged: (value) => _toggleTodo(todo.id, value ?? false),
                  onDelete: (_) => _deleteTodo(todo.id),
                );
              },
            ),
          ),
          _buildInputBar(theme),
        ],
      ),
    );
  }

  Widget _buildInputBar(ThemeData theme) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _addTodo(),
                decoration: InputDecoration(
                  hintText: "Nueva tarea",
                  filled: true,
                  fillColor: theme.colorScheme.surfaceContainerHigh,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              onPressed: _addTodo,
              icon: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}