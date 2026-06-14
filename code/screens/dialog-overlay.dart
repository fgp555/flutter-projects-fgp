import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// =====================================================
// APP PRINCIPAL
// =====================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explorador de Diálogos y Overlays',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}

// =====================================================
// HOME PAGE: menú con distintos tipos de diálogos/overlays
// =====================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime? _fechaSeleccionada;
  TimeOfDay? _horaSeleccionada;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diálogos y Overlays'),
        actions: [
          // ----- PopupMenuButton (menú de tres puntos) -----
          PopupMenuButton<String>(
            onSelected: (valor) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Seleccionaste: $valor')),
              );
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'Editar', child: Text('Editar')),
              const PopupMenuItem(value: 'Compartir', child: Text('Compartir')),
              const PopupMenuItem(
                value: 'Eliminar',
                child: Text('Eliminar', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Cada botón muestra un tipo distinto de overlay.',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // ----- 1. AlertDialog simple -----
          _MenuCard(
            icon: Icons.info_outline,
            title: '1. AlertDialog simple',
            subtitle: 'Diálogo informativo con un botón',
            onTap: () => _mostrarAlertaSimple(context),
          ),

          // ----- 2. AlertDialog de confirmación -----
          _MenuCard(
            icon: Icons.delete_outline,
            title: '2. Confirmación (Sí/No)',
            subtitle: 'Diálogo con dos acciones y respuesta',
            onTap: () => _mostrarConfirmacion(context),
          ),

          // ----- 3. AlertDialog con input -----
          _MenuCard(
            icon: Icons.edit,
            title: '3. Diálogo con TextField',
            subtitle: 'Pide datos al usuario dentro del diálogo',
            onTap: () => _mostrarDialogoConInput(context),
          ),

          // ----- 4. SimpleDialog (lista de opciones) -----
          _MenuCard(
            icon: Icons.list,
            title: '4. SimpleDialog',
            subtitle: 'Lista de opciones para elegir una',
            onTap: () => _mostrarSimpleDialog(context),
          ),

          // ----- 5. showModalBottomSheet -----
          _MenuCard(
            icon: Icons.vertical_align_bottom,
            title: '5. Modal Bottom Sheet',
            subtitle: 'Panel que sube desde abajo',
            onTap: () => _mostrarBottomSheet(context),
          ),

          // ----- 6. Bottom Sheet con drag (DraggableScrollableSheet) -----
          _MenuCard(
            icon: Icons.open_in_full,
            title: '6. Bottom Sheet arrastrable',
            subtitle: 'Se puede expandir arrastrando hacia arriba',
            onTap: () => _mostrarDraggableBottomSheet(context),
          ),

          // ----- 7. SnackBar simple -----
          _MenuCard(
            icon: Icons.message,
            title: '7. SnackBar',
            subtitle: 'Mensaje temporal en la parte inferior',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Esto es un SnackBar')),
              );
            },
          ),

          // ----- 8. SnackBar con acción -----
          _MenuCard(
            icon: Icons.undo,
            title: '8. SnackBar con acción',
            subtitle: 'Incluye un botón (ej: "Deshacer")',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Elemento eliminado'),
                  action: SnackBarAction(
                    label: 'Deshacer',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Acción deshecha')),
                      );
                    },
                  ),
                ),
              );
            },
          ),

          // ----- 9. DatePicker -----
          _MenuCard(
            icon: Icons.calendar_today,
            title: '9. showDatePicker',
            subtitle: _fechaSeleccionada == null
                ? 'Ninguna fecha seleccionada'
                : 'Fecha: ${_fechaSeleccionada!.day}/${_fechaSeleccionada!.month}/${_fechaSeleccionada!.year}',
            onTap: () async {
              final fecha = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
              );
              if (fecha != null) {
                setState(() {
                  _fechaSeleccionada = fecha;
                });
              }
            },
          ),

          // ----- 10. TimePicker -----
          _MenuCard(
            icon: Icons.access_time,
            title: '10. showTimePicker',
            subtitle: _horaSeleccionada == null
                ? 'Ninguna hora seleccionada'
                : 'Hora: ${_horaSeleccionada!.format(context)}',
            onTap: () async {
              final hora = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
              if (hora != null) {
                setState(() {
                  _horaSeleccionada = hora;
                });
              }
            },
          ),

          const SizedBox(height: 24),

          // ----- 11. Tooltip -----
          const Center(
            child: Column(
              children: [
                Text('11. Tooltip (mantén presionado el icono):'),
                SizedBox(height: 8),
                Tooltip(
                  message: 'Este es un Tooltip',
                  child: Icon(Icons.help_outline, size: 36),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ----- 12. Banner de Material -----
          _MenuCard(
            icon: Icons.warning_amber,
            title: '12. MaterialBanner',
            subtitle: 'Mensaje persistente arriba del contenido',
            onTap: () {
              ScaffoldMessenger.of(context).showMaterialBanner(
                MaterialBanner(
                  content: const Text('Esto es un MaterialBanner'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
                      },
                      child: const Text('Cerrar'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ===================================================
  // 1. AlertDialog simple
  // ===================================================
  void _mostrarAlertaSimple(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 40),
        title: const Text('Operación exitosa'),
        content: const Text('Los datos se guardaron correctamente.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  // ===================================================
  // 2. AlertDialog de confirmación
  // ===================================================
  void _mostrarConfirmacion(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Eliminar elemento?'),
        content: const Text('Esta acción no se puede deshacer.'),
        actions: [
          // botón "Cancelar" -> pop(false)
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          // botón "Eliminar" -> pop(true)
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    ).then((confirmado) {
      // 'then' se ejecuta cuando el diálogo se cierra
      if (confirmado == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Elemento eliminado')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cancelado')),
        );
      }
    });
  }

  // ===================================================
  // 3. AlertDialog con TextField
  // ===================================================
  void _mostrarDialogoConInput(BuildContext context) {
    final controlador = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nuevo elemento'),
        content: TextField(
          controller: controlador,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Escribe un nombre...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              final texto = controlador.text;
              Navigator.pop(context); // cerrar el diálogo primero
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Creaste: "$texto"')),
              );
            },
            child: const Text('Crear'),
          ),
        ],
      ),
    );
  }

  // ===================================================
  // 4. SimpleDialog (lista de opciones)
  // ===================================================
  void _mostrarSimpleDialog(BuildContext context) {
    showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Elige un color'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'Rojo'),
            child: const Row(
              children: [
                Icon(Icons.circle, color: Colors.red),
                SizedBox(width: 8),
                Text('Rojo'),
              ],
            ),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'Verde'),
            child: const Row(
              children: [
                Icon(Icons.circle, color: Colors.green),
                SizedBox(width: 8),
                Text('Verde'),
              ],
            ),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'Azul'),
            child: const Row(
              children: [
                Icon(Icons.circle, color: Colors.blue),
                SizedBox(width: 8),
                Text('Azul'),
              ],
            ),
          ),
        ],
      ),
    ).then((color) {
      if (color != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Elegiste: $color')),
        );
      }
    });
  }

  // ===================================================
  // 5. Modal Bottom Sheet simple
  // ===================================================
  void _mostrarBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          children: [
            const ListTile(
              leading: Icon(Icons.share),
              title: Text('Compartir'),
            ),
            const ListTile(
              leading: Icon(Icons.edit),
              title: Text('Editar'),
            ),
            ListTile(
              leading: const Icon(Icons.close),
              title: const Text('Cerrar'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  // ===================================================
  // 6. Draggable Bottom Sheet (se puede expandir)
  // ===================================================
  void _mostrarDraggableBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // permite que ocupe más altura
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.4,
          minChildSize: 0.2,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: 20,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      'Arrastra hacia arriba para expandir',
                      style: TextStyle(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  );
                }
                return ListTile(title: Text('Elemento $index'));
              },
            );
          },
        );
      },
    );
  }
}

// =====================================================
// Widget reutilizable para las tarjetas del menú
// =====================================================
class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}