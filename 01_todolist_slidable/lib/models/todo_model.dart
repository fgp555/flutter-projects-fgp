class TodoModel {
  final int id;
  final String title;
  final bool completed;

  const TodoModel({
    required this.id,
    required this.title,
    this.completed = false,
  });

  TodoModel copyWith({int? id, String? title, bool? completed}) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
    );
  }
}
