import 'package:flutter/material.dart';
import 'dart:typed_data'; 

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
      title: 'Explorador de Imágenes',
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
// HOME PAGE: TabBar con ejemplos de imágenes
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
        title: const Text('Imágenes y Assets'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Image.network'),
            Tab(text: 'Loading/Error'),
            Tab(text: 'Avatares'),
            Tab(text: 'Galería'),
            Tab(text: 'Hero'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          ImageNetworkDemo(),
          LoadingErrorDemo(),
          AvatarsDemo(),
          GaleriaDemo(),
          HeroImageDemo(),
        ],
      ),
    );
  }
}

// =====================================================
// 1. Image.network básico + BoxFit
// =====================================================
class ImageNetworkDemo extends StatelessWidget {
  const ImageNetworkDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Image.network carga una imagen desde una URL.\n'
            'BoxFit controla cómo se ajusta dentro del espacio.',
          ),
          const SizedBox(height: 16),

          // ----- Imagen simple -----
          const Text('Imagen simple:'),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://picsum.photos/600/300',
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),

          // ----- Comparación de BoxFit -----
          const Text('Distintos valores de BoxFit:'),
          const SizedBox(height: 8),
          _BoxFitExample(label: 'BoxFit.cover', fit: BoxFit.cover),
          const SizedBox(height: 12),
          _BoxFitExample(label: 'BoxFit.contain', fit: BoxFit.contain),
          const SizedBox(height: 12),
          _BoxFitExample(label: 'BoxFit.fill', fit: BoxFit.fill),
          const SizedBox(height: 12),
          _BoxFitExample(label: 'BoxFit.fitWidth', fit: BoxFit.fitWidth),
        ],
      ),
    );
  }
}

class _BoxFitExample extends StatelessWidget {
  final String label;
  final BoxFit fit;

  const _BoxFitExample({required this.label, required this.fit});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 4),
        Container(
          height: 120,
          width: double.infinity,
          color: Colors.grey.withOpacity(0.2),
          child: Image.network(
            // imagen fija (seed) para comparar el mismo contenido
            'https://picsum.photos/seed/flutter/400/200',
            fit: fit,
          ),
        ),
      ],
    );
  }
}

// =====================================================
// 2. Loading placeholder + manejo de errores
// =====================================================
class LoadingErrorDemo extends StatelessWidget {
  const LoadingErrorDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'loadingBuilder muestra algo mientras carga.\n'
            'errorBuilder muestra algo si falla la carga.',
          ),
          const SizedBox(height: 16),

          // ----- Con loadingBuilder -----
          const Text('Con indicador de carga:'),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://picsum.photos/seed/loading/600/300',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child; // ya cargó
                return Container(
                  height: 180,
                  color: Colors.grey.withOpacity(0.2),
                  alignment: Alignment.center,
                  child: CircularProgressIndicator(
                    // progreso real si el servidor lo informa
                    value: progress.expectedTotalBytes != null
                        ? progress.cumulativeBytesLoaded /
                            progress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // ----- Con errorBuilder (URL inválida a propósito) -----
          const Text('Con manejo de error (URL inválida):'),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://url-que-no-existe.example/foto.jpg',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: Colors.grey.withOpacity(0.2),
                  alignment: Alignment.center,
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.broken_image, size: 50, color: Colors.grey),
                      SizedBox(height: 8),
                      Text('No se pudo cargar la imagen'),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // ----- FadeInImage (placeholder local + fade) -----
          const Text('FadeInImage (transición suave):'),
          const SizedBox(height: 8),
          const Text(
            'Nota: usa un MemoryImage transparente como placeholder\n'
            'para no requerir un asset local.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: FadeInImage(
              placeholder: MemoryImage(_transparentImageBytes),
              image: const NetworkImage('https://picsum.photos/seed/fade/600/300'),
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              fadeInDuration: const Duration(milliseconds: 600),
            ),
          ),
        ],
      ),
    );
  }
}

// Imagen PNG transparente de 1x1 px en bytes (no requiere archivo asset)
final _transparentImageBytes = Uint8List.fromList(<int>[
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

// =====================================================
// 3. Avatares circulares (CircleAvatar)
// =====================================================
class AvatarsDemo extends StatelessWidget {
  const AvatarsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CircleAvatar muestra una imagen o icono\n'
            'recortado en forma circular.',
          ),
          const SizedBox(height: 16),

          // ----- Tamaños distintos -----
          const Text('Distintos tamaños:'),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=1'),
              ),
              CircleAvatar(
                radius: 36,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=2'),
              ),
              CircleAvatar(
                radius: 48,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // ----- Avatar con icono de fallback -----
          const Text('Avatar con borde y icono superpuesto:'),
          const SizedBox(height: 8),
          Stack(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=8'),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // ----- Lista de usuarios con avatares -----
          const Text('Lista de usuarios:'),
          const SizedBox(height: 8),
          ...List.generate(5, (index) {
            return ListTile(
              leading: CircleAvatar(
                backgroundImage:
                    NetworkImage('https://i.pravatar.cc/150?img=${index + 10}'),
              ),
              title: Text('Usuario ${index + 1}'),
              subtitle: const Text('usuario@correo.com'),
            );
          }),
        ],
      ),
    );
  }
}

// =====================================================
// 4. Galería con GridView
// =====================================================
class GaleriaDemo extends StatelessWidget {
  const GaleriaDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1,
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        // 'seed' fijo por índice -> siempre la misma imagen para esa celda
        final url = 'https://picsum.photos/seed/galeria$index/400/400';
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            url,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                color: Colors.grey.withOpacity(0.2),
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              );
            },
          ),
        );
      },
    );
  }
}

// =====================================================
// 5. Hero con imágenes de red (galería -> detalle)
// =====================================================
class HeroImageDemo extends StatelessWidget {
  const HeroImageDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Toca una imagen para verla en grande\n'
            'con una transición Hero.',
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: 9,
            itemBuilder: (context, index) {
              final url = 'https://picsum.photos/seed/hero$index/400/400';
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetalleImagenPage(
                        url: url,
                        tag: 'hero-img-$index',
                      ),
                    ),
                  );
                },
                child: Hero(
                  tag: 'hero-img-$index',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(url, fit: BoxFit.cover),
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

// Pantalla de detalle para el Hero
class DetalleImagenPage extends StatelessWidget {
  final String url;
  final String tag;

  const DetalleImagenPage({super.key, required this.url, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de imagen')),
      body: Center(
        child: Hero(
          tag: tag,
          child: Image.network(url, fit: BoxFit.contain),
        ),
      ),
    );
  }
}