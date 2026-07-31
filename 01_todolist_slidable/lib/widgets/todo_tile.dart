import 'package:app/models/todo_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoTile extends StatelessWidget {
  const TodoTile({
    super.key,
    required this.todoItem,
    required this.onUpdate,
    required this.onDelete,
  });

  final TodoModel todoItem;
  final ValueChanged<bool?> onUpdate;
  final void Function(BuildContext) onDelete;

  @override
  Widget build(BuildContext context) {
    final colorsTheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              backgroundColor: colorsTheme.error,
              foregroundColor: colorsTheme.onError,
              onPressed: onDelete,
              icon: Icons.delete,
              borderRadius: BorderRadius.circular(16),
            ),
          ],
        ),
        child: Material(
          // color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(16),
          color: colorsTheme.surfaceContainer,
          child: InkWell(
            onTap: () => onUpdate(!todoItem.completed),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Checkbox(
                    activeColor: colorsTheme.primary,
                    value: todoItem.completed,
                    onChanged: onUpdate,
                  ),
                  Expanded(
                    child: Text(
                      todoItem.title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        decoration: todoItem.completed
                            ? TextDecoration.lineThrough
                            : null,
                        color: todoItem.completed
                            ? colorsTheme.outline
                            : colorsTheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
