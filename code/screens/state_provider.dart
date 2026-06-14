import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// =====================================================
// NOTA: Este archivo requiere el paquete 'provider'.
// Agrega esto a tu pubspec.yaml:
//
// dependencies:
//   flutter:
//     sdk: flutter
//   provider: ^6.1.2
//
// Luego ejecuta: flutter pub get
// =====================================================

void main() {
  runApp(
    // ----- MultiProvider: registra varios "estados globales" -----
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

// =====================================================
// APP PRINCIPAL
// =====================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 'watch' escucha cambios en ThemeProvider y reconstruye MyApp
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Explorador de Estado',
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
      // El themeMode ahora viene del Provider, no es fijo
      themeMode: themeProvider.themeMode,
      home: const HomePage(),
    );
  }
}

// =====================================================
// 1. ThemeProvider
// Maneja el tema (claro/oscuro/sistema) de forma global
// =====================================================
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners(); // avisa a todos los widgets que escuchan
  }

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    notifyListeners();
  }
}

// =====================================================
// 2. CounterProvider
// Contador global accesible desde cualquier pantalla
// =====================================================
class CounterProvider extends ChangeNotifier {
  int _contador = 0;

  int get contador => _contador;

  void incrementar() {
    _contador++;
    notifyListeners();
  }

  void decrementar() {
    if (_contador > 0) _contador--;
    notifyListeners();
  }

  void reiniciar() {
    _contador = 0;
    notifyListeners();
  }
}

// =====================================================
// 3. CartProvider
// Carrito de compras: lista de items + total
// =====================================================
class Producto {
  final String nombre;
  final double precio;

  Producto({required this.nombre, required this.precio});
}

class CartProvider extends ChangeNotifier {
  final List<Producto> _items = [];

  List<Producto> get items => List.unmodifiable(_items);

  int get cantidad => _items.length;

  double get total => _items.fold(0, (suma, item) => suma + item.precio);

  void agregar(Producto producto) {
    _items.add(producto);
    notifyListeners();
  }

  void quitar(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void limpiar() {
    _items.clear();
    notifyListeners();
  }
}

// =====================================================
// HOME PAGE: TabBar con los distintos ejemplos
// =====================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estado más allá de setState'),
        actions: [
          // Botón de tema accesible desde cualquier tab
          const _ThemeToggleButton(),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Tema'),
            Tab(text: 'Contador'),
            Tab(text: 'Carrito'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          ThemeDemo(),
          CounterDemo(),
          CartDemo.name(),
        ],
      ),
    );
  }
}

// =====================================================
// Botón de tema en el AppBar (Consumer)
// =====================================================
class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton();

  @override
  Widget build(BuildContext context) {
    // Consumer reconstruye SOLO este widget cuando cambia ThemeProvider
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return IconButton(
          icon: Icon(
            themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
          ),
          onPressed: () => themeProvider.toggleTheme(),
        );
      },
    );
  }
}

// =====================================================
// TAB 1: Demo de ThemeProvider
// =====================================================
class ThemeDemo extends StatelessWidget {
  const ThemeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    // watch() reconstruye este widget cuando ThemeProvider notifica cambios
    final themeProvider = context.watch<ThemeProvider>();

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            size: 80,
          ),
          const SizedBox(height: 16),
          Text(
            'Modo actual: ${themeProvider.themeMode.name}',
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 24),

          // SegmentedButton para elegir entre los 3 modos
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.light,
                label: Text('Claro'),
                icon: Icon(Icons.light_mode),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text('Oscuro'),
                icon: Icon(Icons.dark_mode),
              ),
              ButtonSegment(
                value: ThemeMode.system,
                label: Text('Sistema'),
                icon: Icon(Icons.settings_suggest),
              ),
            ],
            selected: {themeProvider.themeMode},
            onSelectionChanged: (seleccion) {
              // read() porque solo necesitamos LLAMAR un método,
              // no escuchar cambios aquí
              context.read<ThemeProvider>().setThemeMode(seleccion.first);
            },
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Este estado es GLOBAL: si cambias de tab\n'
              'o de pantalla, el tema se mantiene.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// TAB 2: Demo de CounterProvider
// =====================================================
class CounterDemo extends StatelessWidget {
  const CounterDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Contador global (ChangeNotifier)',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // Consumer: reconstruye solo el Text cuando cambia el contador
          Consumer<CounterProvider>(
            builder: (context, counter, child) {
              return Text(
                '${counter.contador}',
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                heroTag: 'decrementar',
                onPressed: () =>
                    context.read<CounterProvider>().decrementar(),
                child: const Icon(Icons.remove),
              ),
              const SizedBox(width: 16),
              FloatingActionButton(
                heroTag: 'reiniciar',
                onPressed: () => context.read<CounterProvider>().reiniciar(),
                child: const Icon(Icons.refresh),
              ),
              const SizedBox(width: 16),
              FloatingActionButton(
                heroTag: 'incrementar',
                onPressed: () =>
                    context.read<CounterProvider>().incrementar(),
                child: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'context.read(): llama un método sin escuchar cambios.\n'
              'context.watch(): reconstruye el widget al notificar.\n'
              'Consumer: igual que watch, pero limita la reconstrucción\n'
              'a una parte específica del árbol.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// TAB 3: Demo de CartProvider (lista + total)
// =====================================================
class CartDemo extends StatelessWidget {
  const CartDemo({super.key});

  // Catálogo de productos disponibles
  static final List<Producto> _catalogo = [
    Producto(nombre: 'Café', precio: 8.50),
    Producto(nombre: 'Sándwich', precio: 12.00),
    Producto(nombre: 'Jugo natural', precio: 6.00),
    Producto(nombre: 'Postre', precio: 9.50),
  ];

  const CartDemo.name({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ----- Catálogo -----
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Catálogo',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        ..._catalogo.map((producto) {
          return ListTile(
            leading: const Icon(Icons.shopping_bag_outlined),
            title: Text(producto.nombre),
            subtitle: Text('\$${producto.precio.toStringAsFixed(2)}'),
            trailing: IconButton(
              icon: const Icon(Icons.add_circle, color: Colors.green),
              onPressed: () {
                context.read<CartProvider>().agregar(producto);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${producto.nombre} agregado al carrito'),
                    duration: const Duration(milliseconds: 800),
                  ),
                );
              },
            ),
          );
        }),

        const Divider(),

        // ----- Carrito -----
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Text(
                'Carrito',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Spacer(),
              // Consumer para mostrar la cantidad de items
              Consumer<CartProvider>(
                builder: (context, cart, child) {
                  return Text('${cart.cantidad} items');
                },
              ),
            ],
          ),
        ),

        // Lista de items en el carrito
        Expanded(
          child: Consumer<CartProvider>(
            builder: (context, cart, child) {
              if (cart.items.isEmpty) {
                return const Center(
                  child: Text(
                    'El carrito está vacío',
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }
              return ListView.builder(
                itemCount: cart.items.length,
                itemBuilder: (context, index) {
                  final producto = cart.items[index];
                  return ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.green),
                    title: Text(producto.nombre),
                    subtitle: Text('\$${producto.precio.toStringAsFixed(2)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => cart.quitar(index),
                    ),
                  );
                },
              );
            },
          ),
        ),

        // ----- Total y botón limpiar -----
        Consumer<CartProvider>(
          builder: (context, cart, child) {
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                border: const Border(top: BorderSide(color: Colors.grey)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Total: \$${cart.total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: cart.items.isEmpty ? null : cart.limpiar,
                    child: const Text('Vaciar'),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}