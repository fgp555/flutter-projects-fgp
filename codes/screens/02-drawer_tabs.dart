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
      title: 'Aprendiendo Widgets',
      debugShowCheckedModeBanner: false,

      // ----- Tema claro -----
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),

      // ----- Tema oscuro -----
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      // ----- Sigue el tema del sistema (dispositivo) -----
      themeMode: ThemeMode.system,

      home: const HomePage(),
    );
  }
}

// =====================================================
// HOME PAGE (contenedor principal con Drawer + Bottom Nav)
// =====================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ===== Índice de la pestaña inferior seleccionada =====
  int _currentIndex = 0;

  // Títulos para el AppBar según la pestaña inferior
  final List<String> _titulos = const ['Inicio', 'Buscar', 'Shorts', 'Perfil'];

  // Páginas asociadas a cada ítem del Bottom Navigation Bar
  final List<Widget> _pages = const [
    HomeTabContent(), // Pestaña "Home" -> contiene el TabBar con 3 tabs
    BuscarPage(),
    ShortsPage(),
    PerfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ===== AppBar =====
      appBar: AppBar(title: Text(_titulos[_currentIndex])),

      // ===== Drawer (menú lateral) =====
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(radius: 30, child: Icon(Icons.person, size: 30)),
                  SizedBox(height: 8),
                  Text(
                    'Mi Usuario',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    'usuario@correo.com',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configuración'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Ir a configuración')),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Cerrar sesión'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),

      // ===== Body: muestra la página según la pestaña inferior =====
      body: _pages[_currentIndex],

      // ===== Bottom Navigation Bar =====
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Buscar'),
          NavigationDestination(
            icon: Icon(Icons.video_library),
            label: 'Shorts',
          ),
          NavigationDestination(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}

// =====================================================
// CONTENIDO DE LA PESTAÑA "HOME"
// (Contiene el TabBar interno con 3 sub-pestañas)
// =====================================================
class HomeTabContent extends StatefulWidget {
  const HomeTabContent({super.key});

  @override
  State<HomeTabContent> createState() => _HomeTabContentState();
}

class _HomeTabContentState extends State<HomeTabContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // ===== Variables de estado de los widgets =====
  int _contador = 0;
  bool _switchValue = false;
  double _sliderValue = 50;
  String _textoIngresado = '';
  bool _checkboxValue = false;
  String? _radioValue = 'opcion1';
  String _dropdownValue = 'Manzana';

  final List<String> _frutas = ['Manzana', 'Pera', 'Uva', 'Sandía'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _incrementar() {
    setState(() {
      _contador++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ===== TabBar (sub-pestañas dentro de la pestaña Home) =====
        Material(
          color: Theme.of(context).colorScheme.surface,
          child: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(icon: Icon(Icons.widgets), text: 'Básicos'),
              Tab(icon: Icon(Icons.input), text: 'Entradas'),
              Tab(icon: Icon(Icons.list), text: 'Listas'),
            ],
          ),
        ),

        // ===== Contenido de cada sub-pestaña =====
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildTabBasicos(),
              _buildTabEntradas(),
              _buildTabListas(),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================
  // SUB-TAB 1: Widgets básicos
  // ============================================
  Widget _buildTabBasicos() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ----- Text -----
          const Text(
            'Hola, soy un Text',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // ----- Container -----
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Soy un Container con color y bordes redondeados',
            ),
          ),
          const SizedBox(height: 16),

          // ----- Row con Icon -----
          Row(
            children: const [
              Icon(Icons.star, color: Colors.amber),
              SizedBox(width: 8),
              Icon(Icons.favorite, color: Colors.red),
              SizedBox(width: 8),
              Icon(Icons.thumb_up, color: Colors.blue),
            ],
          ),
          const SizedBox(height: 16),

          // ----- Contador con botón -----
          Text('Contador: $_contador', style: const TextStyle(fontSize: 18)),
          ElevatedButton(
            onPressed: _incrementar,
            child: const Text('Incrementar'),
          ),
          const SizedBox(height: 16),

          // ----- Chip -----
          Wrap(
            spacing: 8,
            children: const [
              Chip(label: Text('Flutter')),
              Chip(label: Text('Dart')),
              Chip(avatar: Icon(Icons.tag), label: Text('Widgets')),
            ],
          ),
          const SizedBox(height: 16),

          // ----- Indicadores de progreso -----
          const Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Expanded(child: LinearProgressIndicator(value: 0.6)),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================
  // SUB-TAB 2: Widgets de entrada
  // ============================================
  Widget _buildTabEntradas() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ----- TextField -----
          TextField(
            decoration: const InputDecoration(
              labelText: 'Escribe algo',
              border: OutlineInputBorder(),
            ),
            onChanged: (valor) {
              setState(() {
                _textoIngresado = valor;
              });
            },
          ),
          const SizedBox(height: 8),
          Text('Escribiste: $_textoIngresado'),
          const SizedBox(height: 16),

          // ----- Switch -----
          Row(
            children: [
              const Text('Switch:'),
              Switch(
                value: _switchValue,
                onChanged: (valor) {
                  setState(() {
                    _switchValue = valor;
                  });
                },
              ),
              Text(_switchValue ? 'Activado' : 'Desactivado'),
            ],
          ),

          // ----- Checkbox -----
          Row(
            children: [
              Checkbox(
                value: _checkboxValue,
                onChanged: (valor) {
                  setState(() {
                    _checkboxValue = valor ?? false;
                  });
                },
              ),
              const Text('Checkbox'),
            ],
          ),

          // ----- Radio buttons -----
          const Text('Radio buttons:'),
          RadioListTile<String>(
            title: const Text('Opción 1'),
            value: 'opcion1',
            groupValue: _radioValue,
            onChanged: (valor) {
              setState(() {
                _radioValue = valor;
              });
            },
          ),
          RadioListTile<String>(
            title: const Text('Opción 2'),
            value: 'opcion2',
            groupValue: _radioValue,
            onChanged: (valor) {
              setState(() {
                _radioValue = valor;
              });
            },
          ),
          const SizedBox(height: 16),

          // ----- DropdownButton -----
          Row(
            children: [
              const Text('Fruta: '),
              DropdownButton<String>(
                value: _dropdownValue,
                items: _frutas.map((fruta) {
                  return DropdownMenuItem(value: fruta, child: Text(fruta));
                }).toList(),
                onChanged: (valor) {
                  setState(() {
                    _dropdownValue = valor!;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          // ----- Slider -----
          Text('Slider: ${_sliderValue.toStringAsFixed(0)}'),
          Slider(
            value: _sliderValue,
            min: 0,
            max: 100,
            divisions: 10,
            label: _sliderValue.round().toString(),
            onChanged: (valor) {
              setState(() {
                _sliderValue = valor;
              });
            },
          ),
        ],
      ),
    );
  }

  // ============================================
  // SUB-TAB 3: Listas y Cards
  // ============================================
  Widget _buildTabListas() {
    return Column(
      children: [
        // ----- Card -----
        Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Soy una Card'),
              subtitle: const Text('Con un ListTile dentro'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tocaste la Card')),
                );
              },
            ),
          ),
        ),

        // ----- ListView -----
        Expanded(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('Elemento ${index + 1}'),
                subtitle: const Text('Subtítulo de ejemplo'),
                trailing: const Icon(Icons.chevron_right),
              );
            },
          ),
        ),
      ],
    );
  }
}

// =====================================================
// PÁGINA "BUSCAR"
// =====================================================
class BuscarPage extends StatelessWidget {
  const BuscarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text('Pantalla de Buscar', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}

// =====================================================
// PÁGINA "SHORTS"
// =====================================================
class ShortsPage extends StatelessWidget {
  const ShortsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.video_library, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text('Pantalla de Shorts', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}

// =====================================================
// PÁGINA "PERFIL"
// =====================================================
class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
          SizedBox(height: 16),
          Text('Mi Usuario', style: TextStyle(fontSize: 20)),
          Text('usuario@correo.com', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
