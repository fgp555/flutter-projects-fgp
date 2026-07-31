import 'package:app/models/todo_model.dart';
import 'package:app/widgets/fab.dart';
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
    TodoModel(id: 1, title: "Learn Java"),
    TodoModel(id: 2, title: "Training gym"),
    TodoModel(id: 3, title: "Buy pant"),
  ];

  int get _pendingCount => _todosData.where((t) => !t.completed).length;

  void _create() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      final id = DateTime.now().millisecondsSinceEpoch;
      _todosData.add(TodoModel(id: id, title: text));
    });
    _controller.clear();
    FocusScope.of(context).unfocus();
  }

  void _update(int id, bool value) {
    final index = _todosData.indexWhere((t) => t.id == id);
    setState(() {
      if (index != -1) {
        _todosData[index] = _todosData[index].copyWith(completed: value);
      }
    });
  }

  void _delete(int id) {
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
      floatingActionButton: FAB(onCreate: _create, controller: _controller),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _todosData.length,
              itemBuilder: (context, index) {
                final todoItem = _todosData[index];
                return TodoTile(
                  key: ValueKey(todoItem.id),
                  todoItem: todoItem,
                  onUpdate: (value) => _update(todoItem.id, value ?? false),
                  onDelete: (_) => _delete(todoItem.id),
                );
              },
            ),
          ),

          // TodoInputBar(controller: _controller, onSubmit: _create),
        ],
      ),
    );
  }
}
