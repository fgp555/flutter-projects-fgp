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
      title: 'Otros Widgets de UI',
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
// HOME PAGE: TabBar con cada widget
// =====================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Contador de notificaciones para el Badge
  int _notificaciones = 3;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Otros widgets de UI'),
        actions: [
          // ----- PopupMenuButton: menú de tres puntos -----
          PopupMenuButton<String>(
            onSelected: (valor) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Seleccionaste: $valor')),
              );
              if (valor == 'Marcar leídas') {
                setState(() => _notificaciones = 0);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'Marcar leídas',
                child: ListTile(
                  leading: Icon(Icons.mark_email_read),
                  title: Text('Marcar leídas'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'Configuración',
                child: ListTile(
                  leading: Icon(Icons.settings),
                  title: Text('Configuración'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'Cerrar sesión',
                child: ListTile(
                  leading: Icon(Icons.logout, color: Colors.red),
                  title: Text('Cerrar sesión', style: TextStyle(color: Colors.red)),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),

          // ----- Badge sobre un icono de perfil -----
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Badge(
              label: Text('$_notificaciones'),
              isLabelVisible: _notificaciones > 0,
              child: IconButton(
                icon: const Icon(Icons.person),
                onPressed: () {
                  setState(() => _notificaciones++);
                },
              ),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'SearchBar'),
            Tab(text: 'ExpansionTile'),
            Tab(text: 'PopupMenu'),
            Tab(text: 'SegmentedButton'),
            Tab(text: 'Stepper'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          SearchBarDemo(),
          ExpansionTileDemo(),
          PopupMenuDemo(),
          SegmentedButtonDemo(),
          StepperDemo(),
        ],
      ),
    );
  }
}

// =====================================================
// 1. SearchBar (Material 3)
// =====================================================
class SearchBarDemo extends StatefulWidget {
  const SearchBarDemo({super.key});

  @override
  State<SearchBarDemo> createState() => _SearchBarDemoState();
}

class _SearchBarDemoState extends State<SearchBarDemo> {
  final List<String> _frutas = [
    'Manzana', 'Pera', 'Uva', 'Sandía', 'Plátano',
    'Naranja', 'Fresa', 'Kiwi', 'Mango', 'Piña',
  ];

  String _busqueda = '';

  @override
  Widget build(BuildContext context) {
    // Filtra la lista según el texto buscado
    final resultados = _frutas
        .where((f) => f.toLowerCase().contains(_busqueda.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: SearchBar(
            hintText: 'Buscar fruta...',
            leading: const Icon(Icons.search),
            // El icono de borrar solo aparece si hay texto
            trailing: _busqueda.isEmpty
                ? null
                : [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(() => _busqueda = ''),
                    ),
                  ],
            onChanged: (valor) {
              setState(() => _busqueda = valor);
            },
          ),
        ),
        Expanded(
          child: resultados.isEmpty
              ? const Center(child: Text('Sin resultados'))
              : ListView.builder(
                  itemCount: resultados.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.eco),
                      title: Text(resultados[index]),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

// =====================================================
// 2. ExpansionTile (acordeón)
// =====================================================
class ExpansionTileDemo extends StatelessWidget {
  const ExpansionTileDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'ExpansionTile crea secciones colapsables,\n'
          'ideal para FAQs o configuraciones agrupadas.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 16),

        // ----- FAQ 1 -----
        const ExpansionTile(
          leading: Icon(Icons.help_outline),
          title: Text('¿Cómo cambio mi contraseña?'),
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Ve a Configuración > Seguridad > Cambiar contraseña '
                  'e ingresa tu contraseña actual y la nueva.',
                ),
              ),
            ),
          ],
        ),

        // ----- FAQ 2 -----
        const ExpansionTile(
          leading: Icon(Icons.payment),
          title: Text('¿Qué métodos de pago aceptan?'),
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Aceptamos tarjetas de crédito, débito y '
                  'transferencias bancarias.',
                ),
              ),
            ),
          ],
        ),

        // ----- FAQ 3: con contenido más complejo -----
        ExpansionTile(
          leading: const Icon(Icons.notifications_outlined),
          title: const Text('Preferencias de notificaciones'),
          children: [
            SwitchListTile(
              title: const Text('Notificaciones por email'),
              value: true,
              onChanged: (_) {},
            ),
            SwitchListTile(
              title: const Text('Notificaciones push'),
              value: false,
              onChanged: (_) {},
            ),
          ],
        ),

        const SizedBox(height: 8),

        // ----- ExpansionPanelList (varios paneles, solo uno abierto) -----
        const Text(
          'ExpansionPanelList: varios paneles controlados juntos',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 8),
        const _ExpansionPanelExample(),
      ],
    );
  }
}

// Ejemplo de ExpansionPanelList (controla expand/collapse manualmente)
class _ExpansionPanelExample extends StatefulWidget {
  const _ExpansionPanelExample();

  @override
  State<_ExpansionPanelExample> createState() =>
      _ExpansionPanelExampleState();
}

class _ExpansionPanelExampleState extends State<_ExpansionPanelExample> {
  final List<_PanelItem> _items = [
    _PanelItem('Envíos', 'Entregamos en 24-48 horas a todo el país.', false),
    _PanelItem('Devoluciones', 'Tienes 30 días para devolver tu producto.', false),
    _PanelItem('Garantía', 'Todos los productos tienen 1 año de garantía.', false),
  ];

  @override
  Widget build(BuildContext context) {
    return ExpansionPanelList(
      expansionCallback: (index, isExpanded) {
        setState(() {
          _items[index].expandido = !_items[index].expandido;
        });
      },
      children: _items.map((item) {
        return ExpansionPanel(
          headerBuilder: (context, isExpanded) {
            return ListTile(title: Text(item.titulo));
          },
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(item.contenido),
            ),
          ),
          isExpanded: item.expandido,
        );
      }).toList(),
    );
  }
}

class _PanelItem {
  final String titulo;
  final String contenido;
  bool expandido;

  _PanelItem(this.titulo, this.contenido, this.expandido);
}

// =====================================================
// 3. PopupMenuButton (variantes)
// =====================================================
class PopupMenuDemo extends StatelessWidget {
  const PopupMenuDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'PopupMenuButton muestra un menú flotante\n'
          'al tocar un icono o widget.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 24),

        // ----- PopupMenu básico con texto -----
        const Text('Básico (icono de tres puntos):'),
        const SizedBox(height: 8),
        Row(
          children: [
            const Text('Elemento de lista'),
            const Spacer(),
            PopupMenuButton<String>(
              onSelected: (valor) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Acción: $valor')),
                );
              },
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'Ver', child: Text('Ver')),
                PopupMenuItem(value: 'Editar', child: Text('Editar')),
                PopupMenuItem(value: 'Eliminar', child: Text('Eliminar')),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),

        // ----- PopupMenu con iconos -----
        const Text('Con iconos y división:'),
        const SizedBox(height: 8),
        Row(
          children: [
            const Text('Documento.pdf'),
            const Spacer(),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz),
              onSelected: (valor) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Acción: $valor')),
                );
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'Descargar',
                  child: ListTile(
                    leading: Icon(Icons.download),
                    title: Text('Descargar'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                PopupMenuItem(
                  value: 'Compartir',
                  child: ListTile(
                    leading: Icon(Icons.share),
                    title: Text('Compartir'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                PopupMenuDivider(),
                PopupMenuItem(
                  value: 'Eliminar',
                  child: ListTile(
                    leading: Icon(Icons.delete, color: Colors.red),
                    title: Text('Eliminar', style: TextStyle(color: Colors.red)),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),

        // ----- PopupMenu desde un widget personalizado -----
        const Text('Desde un avatar (long press / tap):'),
        const SizedBox(height: 8),
        PopupMenuButton<String>(
          onSelected: (valor) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Acción: $valor')),
            );
          },
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'Perfil', child: Text('Ver perfil')),
            PopupMenuItem(value: 'Mensaje', child: Text('Enviar mensaje')),
          ],
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(child: Icon(Icons.person)),
              SizedBox(width: 12),
              Text('Toca aquí'),
            ],
          ),
        ),
      ],
    );
  }
}

// =====================================================
// 4. SegmentedButton
// =====================================================
enum Filtro { todos, activos, completados }

enum Tamanio { s, m, l, xl }

class SegmentedButtonDemo extends StatefulWidget {
  const SegmentedButtonDemo({super.key});

  @override
  State<SegmentedButtonDemo> createState() => _SegmentedButtonDemoState();
}

class _SegmentedButtonDemoState extends State<SegmentedButtonDemo> {
  Filtro _filtro = Filtro.todos;
  Set<Tamanio> _tamanios = {Tamanio.m}; // selección múltiple

  final List<Map<String, dynamic>> _tareas = [
    {'titulo': 'Comprar pan', 'hecho': true},
    {'titulo': 'Estudiar Flutter', 'hecho': false},
    {'titulo': 'Llamar al dentista', 'hecho': false},
    {'titulo': 'Pagar internet', 'hecho': true},
  ];

  @override
  Widget build(BuildContext context) {
    // Filtra tareas según el SegmentedButton
    final tareasFiltradas = _tareas.where((tarea) {
      if (_filtro == Filtro.activos) return tarea['hecho'] == false;
      if (_filtro == Filtro.completados) return tarea['hecho'] == true;
      return true; // todos
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'SegmentedButton es la alternativa moderna\n'
          'a RadioButton/ChoiceChip para selección única o múltiple.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 24),

        // ----- Selección única (filtro de tareas) -----
        const Text('Selección única (filtro):'),
        const SizedBox(height: 8),
        SegmentedButton<Filtro>(
          segments: const [
            ButtonSegment(value: Filtro.todos, label: Text('Todos')),
            ButtonSegment(value: Filtro.activos, label: Text('Activos')),
            ButtonSegment(value: Filtro.completados, label: Text('Hechos')),
          ],
          selected: {_filtro},
          onSelectionChanged: (seleccion) {
            setState(() => _filtro = seleccion.first);
          },
        ),
        const SizedBox(height: 12),

        // Lista de tareas filtrada
        ...tareasFiltradas.map((tarea) {
          return CheckboxListTile(
            title: Text(
              tarea['titulo'],
              style: tarea['hecho']
                  ? const TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: Colors.grey,
                    )
                  : null,
            ),
            value: tarea['hecho'],
            onChanged: (valor) {
              setState(() => tarea['hecho'] = valor ?? false);
            },
          );
        }),

        const Divider(height: 32),

        // ----- Selección múltiple -----
        const Text('Selección múltiple (con iconos):'),
        const SizedBox(height: 8),
        SegmentedButton<Tamanio>(
          multiSelectionEnabled: true,
          emptySelectionAllowed: true,
          segments: const [
            ButtonSegment(value: Tamanio.s, label: Text('S')),
            ButtonSegment(value: Tamanio.m, label: Text('M')),
            ButtonSegment(value: Tamanio.l, label: Text('L')),
            ButtonSegment(value: Tamanio.xl, label: Text('XL')),
          ],
          selected: _tamanios,
          onSelectionChanged: (seleccion) {
            setState(() => _tamanios = seleccion);
          },
        ),
        const SizedBox(height: 8),
        Text('Seleccionado: ${_tamanios.map((t) => t.name.toUpperCase()).join(', ')}'),
      ],
    );
  }
}

// =====================================================
// 5. Stepper (formulario por pasos)
// =====================================================
class StepperDemo extends StatefulWidget {
  const StepperDemo({super.key});

  @override
  State<StepperDemo> createState() => _StepperDemoState();
}

class _StepperDemoState extends State<StepperDemo> {
  int _pasoActual = 0;

  final _nombreController = TextEditingController();
  final _direccionController = TextEditingController();
  String _metodoPago = 'Tarjeta';

  @override
  void dispose() {
    _nombreController.dispose();
    _direccionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stepper(
      currentStep: _pasoActual,
      onStepContinue: () {
        if (_pasoActual < 2) {
          setState(() => _pasoActual++);
        } else {
          // Último paso -> confirmar
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Pedido confirmado'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Nombre: ${_nombreController.text}'),
                  Text('Dirección: ${_direccionController.text}'),
                  Text('Pago: $_metodoPago'),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() => _pasoActual = 0);
                  },
                  child: const Text('Aceptar'),
                ),
              ],
            ),
          );
        }
      },
      onStepCancel: () {
        if (_pasoActual > 0) {
          setState(() => _pasoActual--);
        }
      },
      onStepTapped: (index) {
        setState(() => _pasoActual = index);
      },
      // Botones personalizados (Continuar / Atrás)
      controlsBuilder: (context, details) {
        return Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Row(
            children: [
              FilledButton(
                onPressed: details.onStepContinue,
                child: Text(_pasoActual == 2 ? 'Confirmar' : 'Continuar'),
              ),
              const SizedBox(width: 8),
              if (_pasoActual > 0)
                TextButton(
                  onPressed: details.onStepCancel,
                  child: const Text('Atrás'),
                ),
            ],
          ),
        );
      },
      steps: [
        // ----- Paso 1: Datos personales -----
        Step(
          title: const Text('Datos personales'),
          isActive: _pasoActual >= 0,
          state: _pasoActual > 0 ? StepState.complete : StepState.indexed,
          content: Column(
            children: [
              TextField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),

        // ----- Paso 2: Dirección -----
        Step(
          title: const Text('Dirección de envío'),
          isActive: _pasoActual >= 1,
          state: _pasoActual > 1 ? StepState.complete : StepState.indexed,
          content: Column(
            children: [
              TextField(
                controller: _direccionController,
                decoration: const InputDecoration(
                  labelText: 'Dirección',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),

        // ----- Paso 3: Método de pago -----
        Step(
          title: const Text('Método de pago'),
          isActive: _pasoActual >= 2,
          state: StepState.indexed,
          content: Column(
            children: [
              RadioListTile<String>(
                title: const Text('Tarjeta de crédito/débito'),
                value: 'Tarjeta',
                groupValue: _metodoPago,
                onChanged: (valor) => setState(() => _metodoPago = valor!),
              ),
              RadioListTile<String>(
                title: const Text('Efectivo al recibir'),
                value: 'Efectivo',
                groupValue: _metodoPago,
                onChanged: (valor) => setState(() => _metodoPago = valor!),
              ),
            ],
          ),
        ),
      ],
    );
  }
}