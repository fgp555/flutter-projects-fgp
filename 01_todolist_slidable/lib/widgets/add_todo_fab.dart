import 'package:flutter/material.dart';

class AddTodoFab extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSave;

  const AddTodoFab({super.key, required this.controller, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Theme.of(context).colorScheme.onPrimary,
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) {
            return AlertDialog(
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHigh,
              content: SizedBox(
                height: 120,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextField(
                      controller: controller,
                      autofocus: true,
                      decoration: const InputDecoration(hintText: "New Task"),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            controller.clear();
                            Navigator.pop(context);
                          },
                          child: const Text("Close"),
                        ),
                        ElevatedButton(
                          onPressed: onSave,
                          child: const Text("Save"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: const Icon(Icons.add),
    );
  }
}

/* 
floatingActionButton: AddTodoFab(
  controller: _controller,
  onSave: _addTodo,
),
 */
