```sh
features/
└── todo/
    ├── presentation/
    │   ├── pages/
    │   │   └── todo_page.dart
    │   ├── widgets/
    │   │   └── todo_tile.dart
    │   └── providers/
    │       └── todo_provider.dart
    │
    ├── domain/
    │   ├── entities/
    │   │   └── todo.dart
    │   ├── repositories/
    │   │   └── todo_repository.dart
    │   └── usecases/
    │       ├── get_todos.dart
    │       ├── add_todo.dart
    │       └── delete_todo.dart
    │
    └── data/
        ├── models/
        │   └── todo_model.dart
        ├── datasources/
        │   ├── local_datasource.dart
        │   └── remote_datasource.dart
        └── repositories/
            └── todo_repository_impl.dart
```
