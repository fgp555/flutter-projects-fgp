import 'package:app/models/todo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoTile extends StatelessWidget {
  final TodoModel todoItem;
  final ValueChanged<bool?> onChanged;
  final void Function(BuildContext) onDelete;

  const TodoTile({
    super.key,
    required this.todoItem,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: onDelete,
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
              icon: Icons.delete,
              borderRadius: BorderRadius.circular(16),
            ),
          ],
        ),

        child: Material(
          color: colors.surfaceContainer,
          // color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            // borderRadius: BorderRadius.circular(16),
            onTap: () => onChanged(!todoItem.completed),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Checkbox(
                    activeColor: colors.primary,
                    value: todoItem.completed,
                    onChanged: onChanged,
                  ),
                  Expanded(
                    child: Text(
                      todoItem.title,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        decoration: todoItem.completed
                            ? TextDecoration.lineThrough
                            : null,
                        color: todoItem.completed
                            ? colors.outline
                            : colors.onSurface,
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
