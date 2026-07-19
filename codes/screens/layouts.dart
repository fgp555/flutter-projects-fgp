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
      title: 'Explorador de Layouts',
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
// HOME PAGE: TabBar con varios ejemplos de layouts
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
    _tabController = TabController(length: 6, vsync: this);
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
        title: const Text('Layouts avanzados'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Stack'),
            Tab(text: 'GridView'),
            Tab(text: 'Expanded/Flex'),
            Tab(text: 'Constraints'),
            Tab(text: 'Wrap'),
            Tab(text: 'Combo'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          StackDemo(),
          GridViewDemo(),
          ExpandedFlexDemo(),
          ConstraintsDemo(),
          WrapDemo(),
          ComboDemo(),
        ],
      ),
    );
  }
}

// =====================================================
// 1. Stack + Positioned
// Elementos superpuestos (ej: badge sobre un icono)
// =====================================================
class StackDemo extends StatelessWidget {
  const StackDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Stack permite superponer widgets uno sobre otro.\n'
            'Positioned ubica un widget dentro del Stack\n'
            'usando top/bottom/left/right.',
          ),
          const SizedBox(height: 24),

          // ----- Ejemplo 1: Badge sobre un icono -----
          const Text('Ejemplo 1: Badge de notificación'),
          const SizedBox(height: 8),
          Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.notifications, size: 60),
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 20,
                    minHeight: 20,
                  ),
                  child: const Text(
                    '5',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // ----- Ejemplo 2: Imagen con texto superpuesto -----
          const Text('Ejemplo 2: Tarjeta con texto superpuesto'),
          const SizedBox(height: 8),
          Stack(
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.purple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              Positioned(
                left: 16,
                bottom: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Texto sobre la imagen',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
              const Positioned(
                right: 12,
                top: 12,
                child: Icon(Icons.favorite_border, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // ----- Ejemplo 3: Centrado vs Positioned.fill -----
          const Text('Ejemplo 3: Positioned.fill (ocupa todo el espacio)'),
          const SizedBox(height: 8),
          Container(
            height: 120,
            color: Colors.grey.withOpacity(0.2),
            child: Stack(
              children: [
                const Positioned.fill(
                  child: Center(child: Text('Fondo')),
                ),
                Positioned(
                  left: 10,
                  top: 10,
                  child: Container(
                    width: 40,
                    height: 40,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 2. GridView
// Cuadrícula de elementos (ej: galería)
// =====================================================
class GridViewDemo extends StatelessWidget {
  const GridViewDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'GridView.builder con SliverGridDelegate:\n'
            'define columnas fijas o tamaño máximo por celda.',
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            // 3 columnas fijas, separación entre celdas
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1, // celdas cuadradas
            ),
            itemCount: 21,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.primaries[index % Colors.primaries.length],
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// =====================================================
// 3. Expanded / Flexible
// Distribución de espacio dentro de Row/Column
// =====================================================
class ExpandedFlexDemo extends StatelessWidget {
  const ExpandedFlexDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Expanded ocupa todo el espacio sobrante.\n'
            'flex controla la proporción entre varios Expanded.',
          ),
          const SizedBox(height: 16),

          // ----- Expanded simple -----
          const Text('Expanded simple (1 widget ocupa todo lo que queda):'),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(width: 60, height: 60, color: Colors.red),
              Expanded(
                child: Container(
                  height: 60,
                  color: Colors.blue,
                  alignment: Alignment.center,
                  child: const Text(
                    'Expanded',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // ----- Expanded con flex (proporciones) -----
          const Text('Expanded con flex (proporción 1:2:1):'),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  height: 60,
                  color: Colors.green,
                  alignment: Alignment.center,
                  child: const Text('1', style: TextStyle(color: Colors.white)),
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  height: 60,
                  color: Colors.orange,
                  alignment: Alignment.center,
                  child: const Text('2', style: TextStyle(color: Colors.white)),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  height: 60,
                  color: Colors.purple,
                  alignment: Alignment.center,
                  child: const Text('1', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // ----- Flexible vs Expanded -----
          const Text(
            'Flexible (fit: loose) deja que el widget use\n'
            'solo el espacio que necesita, sin forzarlo:',
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Flexible(
                child: Container(
                  height: 60,
                  color: Colors.teal,
                  alignment: Alignment.center,
                  child: const Text(
                    'Flexible (texto corto)',
                    style: TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Container(width: 60, height: 60, color: Colors.brown),
            ],
          ),
          const SizedBox(height: 24),

          // ----- Column con Expanded -----
          const Text('Column con Expanded (altura distribuida):'),
          const SizedBox(height: 8),
          SizedBox(
            height: 200,
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.indigo,
                    alignment: Alignment.center,
                    child: const Text(
                      'flex: 2',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    color: Colors.indigoAccent,
                    alignment: Alignment.center,
                    child: const Text(
                      'flex: 1',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 4. ConstrainedBox / AspectRatio / SizedBox
// Control de tamaños mínimos, máximos y proporciones
// =====================================================
class ConstraintsDemo extends StatelessWidget {
  const ConstraintsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ConstrainedBox limita el tamaño mínimo/máximo.\n'
            'AspectRatio fuerza una relación ancho/alto.',
          ),
          const SizedBox(height: 16),

          // ----- ConstrainedBox -----
          const Text('ConstrainedBox (mínimo 150 de ancho, sin importar el padre):'),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: 150,
              minHeight: 50,
              maxWidth: 250,
            ),
            child: Container(
              color: Colors.cyan,
              alignment: Alignment.center,
              child: const Text('Min 150 / Max 250'),
            ),
          ),
          const SizedBox(height: 24),

          // ----- AspectRatio -----
          const Text('AspectRatio 16:9 (como un video):'),
          const SizedBox(height: 8),
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              color: Colors.black,
              alignment: Alignment.center,
              child: const Icon(
                Icons.play_circle_fill,
                color: Colors.white,
                size: 50,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // ----- AspectRatio cuadrado -----
          const Text('AspectRatio 1:1 (cuadrado):'),
          const SizedBox(height: 8),
          Center(
            child: FractionallySizedBox(
              widthFactor: 0.5, // 50% del ancho disponible
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  color: Colors.deepOrange,
                  alignment: Alignment.center,
                  child: const Text(
                    '1:1',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // ----- SizedBox con tamaño fijo -----
          const Text('SizedBox con tamaño exacto (100x100):'),
          const SizedBox(height: 8),
          SizedBox(
            width: 100,
            height: 100,
            child: Container(color: Colors.lime),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 5. Wrap
// Acomoda elementos en filas/columnas automáticamente
// =====================================================
class WrapDemo extends StatelessWidget {
  const WrapDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> etiquetas = [
      'Flutter', 'Dart', 'Widgets', 'Layout', 'Stack',
      'GridView', 'Animaciones', 'Material 3', 'Tema',
      'Drawer', 'TabBar', 'Navigation',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Wrap acomoda widgets en varias líneas\n'
            'cuando no caben en una sola fila.',
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8, // espacio horizontal entre items
            runSpacing: 8, // espacio vertical entre líneas
            children: etiquetas.map((texto) {
              return Chip(label: Text(texto));
            }).toList(),
          ),
          const SizedBox(height: 32),

          const Text('Wrap con alignment centrado:'),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: List.generate(8, (index) {
              return Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.primaries[index % Colors.primaries.length],
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 6. Combo: Diseño tipo "card" usando varios layouts juntos
// =====================================================
class ComboDemo extends StatelessWidget {
  const ComboDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ejemplo combinando Stack + Row + Expanded + ConstrainedBox\n'
            'para armar una tarjeta de producto.',
          ),
          const SizedBox(height: 16),

          // ----- Card de producto -----
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen con badge superpuesto (Stack)
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Container(
                        color: Colors.blueGrey,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.shopping_bag,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          '-20%',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),

                // Info del producto (Row + Expanded)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Zapatillas Running',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Cómodas y livianas, ideales para entrenar.',
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              '\$59.99',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            child: const Text('Agregar'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ----- Grid de mini-cards usando GridView dentro de scroll -----
          const Text('GridView.count dentro de un scroll (shrinkWrap):'),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true, // necesario dentro de SingleChildScrollView
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 2.5,
            children: List.generate(4, (index) {
              return Card(
                child: Center(child: Text('Item ${index + 1}')),
              );
            }),
          ),
        ],
      ),
    );
  }
}