```dart

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  final box = await Hive.openBox('mybox');

  // Seeder: solo se ejecuta la primera vez
  if (!box.containsKey('TASKS')) {
    box.put('TASKS', [
      ['Aprender Flutter', false],
      ['Estudiar Hive', false],
      ['Hacer ejercicio', true],
      ['Publicar mi primera app', false],
    ]);
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hive CRUD',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final box = Hive.box('mybox');

  final controller = TextEditingController();

  List tasks = [];

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  // READ
  void loadTasks() {
    tasks = List.from(box.get('TASKS', defaultValue: []));

    setState(() {});
  }

  // CREATE
  void addTask() {
    if (controller.text.trim().isEmpty) return;

    tasks.add([controller.text.trim(), false]);

    box.put('TASKS', tasks);

    controller.clear();

    setState(() {});
  }

  // UPDATE (checkbox)
  void toggleTask(int index) {
    tasks[index][1] = !tasks[index][1];

    box.put('TASKS', tasks);

    setState(() {});
  }

  // UPDATE (texto)
  void editTask(int index) {
    controller.text = tasks[index][0];

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Editar tarea'),
          content: TextField(controller: controller),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  tasks[index][0] = controller.text.trim();

                  box.put('TASKS', tasks);

                  setState(() {});
                }

                controller.clear();

                Navigator.pop(context);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  // DELETE
  void deleteTask(int index) {
    tasks.removeAt(index);

    box.put('TASKS', tasks);

    setState(() {});
  }

  // Diálogo para crear tarea
  void showAddDialog() {
    controller.clear();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Nueva tarea'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'Ingrese una tarea'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                addTask();

                Navigator.pop(context);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hive CRUD')),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (_, index) {
          return ListTile(
            leading: Checkbox(
              value: tasks[index][1],
              onChanged: (_) => toggleTask(index),
            ),
            title: Text(
              tasks[index][0],
              style: TextStyle(
                decoration: tasks[index][1]
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => editTask(index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => deleteTask(index),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
```
