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
      title: 'Explorador de Animaciones',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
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
// HOME PAGE: TabBar con varios ejemplos de animaciones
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
        title: const Text('Animaciones en Flutter'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'AnimatedContainer'),
            Tab(text: 'AnimatedOpacity'),
            Tab(text: 'Positioned'),
            Tab(text: 'CrossFade'),
            Tab(text: 'Controller'),
            Tab(text: 'Hero'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          AnimatedContainerDemo(),
          AnimatedOpacityDemo(),
          AnimatedPositionedDemo(),
          AnimatedCrossFadeDemo(),
          AnimationControllerDemo(),
          HeroDemo(),
        ],
      ),
    );
  }
}

// =====================================================
// 1. AnimatedContainer
// Cambia tamaño, color y forma con animación implícita
// =====================================================
class AnimatedContainerDemo extends StatefulWidget {
  const AnimatedContainerDemo({super.key});

  @override
  State<AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<AnimatedContainerDemo> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // AnimatedContainer anima automáticamente cualquier
          // cambio en width, height, color, borderRadius, etc.
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            width: _expanded ? 250 : 120,
            height: _expanded ? 250 : 120,
            decoration: BoxDecoration(
              color: _expanded ? Colors.purple : Colors.orange,
              borderRadius: BorderRadius.circular(_expanded ? 100 : 16),
            ),
            alignment: Alignment.center,
            child: Text(
              _expanded ? '¡Grande!' : 'Toca',
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _expanded = !_expanded;
              });
            },
            child: const Text('Cambiar'),
          ),
          const SizedBox(height: 16),
          const Text(
            'AnimatedContainer interpola automáticamente\n'
            'tamaño, color y forma entre estados.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 2. AnimatedOpacity
// Aparece / desaparece un widget con fundido
// =====================================================
class AnimatedOpacityDemo extends StatefulWidget {
  const AnimatedOpacityDemo({super.key});

  @override
  State<AnimatedOpacityDemo> createState() => _AnimatedOpacityDemoState();
}

class _AnimatedOpacityDemoState extends State<AnimatedOpacityDemo> {
  bool _visible = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedOpacity(
            opacity: _visible ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 600),
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.favorite,
                color: Colors.white,
                size: 60,
              ),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _visible = !_visible;
              });
            },
            child: Text(_visible ? 'Ocultar' : 'Mostrar'),
          ),
          const SizedBox(height: 16),
          const Text(
            'AnimatedOpacity cambia gradualmente\n'
            'la transparencia de 0.0 a 1.0.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 3. AnimatedPositioned (dentro de un Stack)
// Mueve un elemento de un lado a otro
// =====================================================
class AnimatedPositionedDemo extends StatefulWidget {
  const AnimatedPositionedDemo({super.key});

  @override
  State<AnimatedPositionedDemo> createState() =>
      _AnimatedPositionedDemoState();
}

class _AnimatedPositionedDemoState extends State<AnimatedPositionedDemo> {
  bool _moved = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              // El Container se anima de posición dentro del Stack
              AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                curve: Curves.bounceOut,
                left: _moved ? 200 : 20,
                top: _moved ? 300 : 20,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(Icons.rocket_launch, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _moved = !_moved;
                  });
                },
                child: const Text('Mover'),
              ),
              const SizedBox(height: 8),
              const Text(
                'AnimatedPositioned anima left/top/right/bottom\n'
                'de un widget dentro de un Stack.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// =====================================================
// 4. AnimatedCrossFade
// Transición entre dos widgets distintos
// =====================================================
class AnimatedCrossFadeDemo extends StatefulWidget {
  const AnimatedCrossFadeDemo({super.key});

  @override
  State<AnimatedCrossFadeDemo> createState() => _AnimatedCrossFadeDemoState();
}

class _AnimatedCrossFadeDemoState extends State<AnimatedCrossFadeDemo> {
  bool _showFirst = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 500),
            firstChild: Container(
              width: 180,
              height: 180,
              color: Colors.green,
              alignment: Alignment.center,
              child: const Icon(Icons.thumb_up, color: Colors.white, size: 60),
            ),
            secondChild: Container(
              width: 180,
              height: 180,
              color: Colors.redAccent,
              alignment: Alignment.center,
              child: const Icon(Icons.thumb_down, color: Colors.white, size: 60),
            ),
            crossFadeState: _showFirst
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _showFirst = !_showFirst;
              });
            },
            child: const Text('Cambiar'),
          ),
          const SizedBox(height: 16),
          const Text(
            'AnimatedCrossFade hace una transición\n'
            'de fundido entre dos widgets distintos.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 5. AnimationController + Tween (animación explícita)
// Rotación y escala continua
// =====================================================
class AnimationControllerDemo extends StatefulWidget {
  const AnimationControllerDemo({super.key});

  @override
  State<AnimationControllerDemo> createState() =>
      _AnimationControllerDemoState();
}

class _AnimationControllerDemoState extends State<AnimationControllerDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // El controller define la duración y maneja el "reloj" de la animación
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Tween define el rango de valores (de 0.8 a 1.2)
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // repeat(reverse: true) hace que vaya de 0.8 -> 1.2 -> 0.8 ...
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose(); // muy importante liberar el controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // RotationTransition + ScaleTransition combinadas
          RotationTransition(
            turns: _controller, // gira de 0 a 1 (360°) en bucle
            child: ScaleTransition(
              scale: _scaleAnimation, // escala entre 0.8x y 1.2x
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.refresh,
                  color: Colors.white,
                  size: 50,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => _controller.repeat(reverse: true),
                child: const Text('Reanudar'),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () => _controller.stop(),
                child: const Text('Detener'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'AnimationController + Tween: control total\n'
            'sobre duración, curva y repetición.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 6. Hero
// Transición de un widget entre dos pantallas
// =====================================================
class HeroDemo extends StatelessWidget {
  const HeroDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // El tag debe coincidir con el de la pantalla destino
          Hero(
            tag: 'caja-hero',
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.image, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HeroDetailPage(),
                ),
              );
            },
            child: const Text('Abrir detalle'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Hero anima la transición de un widget\n'
            'compartido entre dos pantallas.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// Pantalla de destino para el Hero
class HeroDetailPage extends StatelessWidget {
  const HeroDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: Center(
        child: Hero(
          tag: 'caja-hero', // mismo tag que en la pantalla anterior
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.circular(24),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.image, color: Colors.white, size: 100),
          ),
        ),
      ),
    );
  }
}