import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// =====================================================
// APP PRINCIPAL
// Usamos rutas con nombre (named routes) definidas aquí
// =====================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explorador de Navegación',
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

      // ----- Ruta inicial -----
      initialRoute: '/',

      // ----- Rutas con nombre -----
      routes: {
        '/': (context) => const HomePage(),
        '/settings': (context) => const SettingsPage(),
      },

      // ----- Ruta para pantallas que necesitan argumentos -----
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => DetailsPage(
              titulo: args['titulo'] as String,
              color: args['color'] as Color,
            ),
          );
        }
        return null; // deja que MaterialApp maneje rutas desconocidas
      },
    );
  }
}

// =====================================================
// HOME PAGE: menú con distintas formas de navegar
// =====================================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navegación entre pantallas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Cada botón muestra una forma distinta de navegar.',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // ----- 1. Navigator.push básico -----
          _MenuCard(
            icon: Icons.arrow_forward,
            title: '1. Navigator.push básico',
            subtitle: 'Ir a una pantalla nueva y volver con el botón atrás',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SecondPage()),
              );
            },
          ),

          // ----- 2. Pasar datos a la siguiente pantalla -----
          _MenuCard(
            icon: Icons.send,
            title: '2. Enviar datos a otra pantalla',
            subtitle: 'Pasar un mensaje como parámetro al constructor',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MessagePage(
                    mensaje: 'Hola desde HomePage 👋',
                  ),
                ),
              );
            },
          ),

          // ----- 3. Recibir un resultado al volver -----
          _MenuCard(
            icon: Icons.reply,
            title: '3. Recibir resultado al volver',
            subtitle: 'La pantalla siguiente devuelve un valor con pop()',
            onTap: () async {
              // await espera hasta que la pantalla se cierre con pop(valor)
              final resultado = await Navigator.push<String>(
                context,
                MaterialPageRoute(builder: (context) => const SelectionPage()),
              );

              // Si el usuario eligió algo (no cerró sin elegir)
              if (resultado != null && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Elegiste: $resultado')),
                );
              }
            },
          ),

          // ----- 4. Ruta con nombre simple -----
          _MenuCard(
            icon: Icons.settings,
            title: '4. Ruta con nombre (pushNamed)',
            subtitle: "Navegar usando '/settings' definido en MaterialApp",
            onTap: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),

          // ----- 5. Ruta con nombre + argumentos -----
          _MenuCard(
            icon: Icons.info,
            title: '5. Ruta con argumentos (onGenerateRoute)',
            subtitle: "Pasar un Map de datos a la ruta '/details'",
            onTap: () {
              Navigator.pushNamed(
                context,
                '/details',
                arguments: {
                  'titulo': 'Detalle desde argumentos',
                  'color': Colors.teal,
                },
              );
            },
          ),

          // ----- 6. Reemplazar pantalla actual -----
          _MenuCard(
            icon: Icons.swap_horiz,
            title: '6. pushReplacement',
            subtitle: 'Reemplaza la pantalla actual (no se puede volver)',
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ReplacedPage(),
                ),
              );
            },
          ),

          // ----- 7. Limpiar todo el historial -----
          _MenuCard(
            icon: Icons.logout,
            title: '7. pushAndRemoveUntil',
            subtitle: 'Simula un "logout": borra todo el historial anterior',
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false, // elimina todas las rutas anteriores
              );
            },
          ),

          // ----- 8. Bottom Sheet (no es pantalla nueva, pero es navegación modal) -----
          _MenuCard(
            icon: Icons.vertical_align_bottom,
            title: '8. showModalBottomSheet',
            subtitle: 'Muestra contenido modal sin cambiar de pantalla',
            onTap: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => const BottomSheetContent(),
              );
            },
          ),

          // ----- 9. Diálogo -----
          _MenuCard(
            icon: Icons.chat_bubble_outline,
            title: '9. showDialog (AlertDialog)',
            subtitle: 'Muestra un diálogo modal sobre la pantalla actual',
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Diálogo'),
                  content: const Text('Esto es un AlertDialog.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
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

// =====================================================
// 1. Pantalla simple (push básico)
// =====================================================
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Segunda pantalla')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Estás en la segunda pantalla'),
            const SizedBox(height: 16),
            ElevatedButton(
              // Navigator.pop vuelve a la pantalla anterior
              onPressed: () => Navigator.pop(context),
              child: const Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// 2. Pantalla que recibe datos por constructor
// =====================================================
class MessagePage extends StatelessWidget {
  final String mensaje;

  const MessagePage({super.key, required this.mensaje});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mensaje recibido')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.mail, size: 60, color: Colors.indigo),
              const SizedBox(height: 16),
              Text(
                mensaje,
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// 3. Pantalla que devuelve un resultado con pop(valor)
// =====================================================
class SelectionPage extends StatelessWidget {
  const SelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final opciones = ['Rojo', 'Verde', 'Azul'];

    return Scaffold(
      appBar: AppBar(title: const Text('Elige una opción')),
      body: ListView(
        children: opciones.map((opcion) {
          return ListTile(
            title: Text(opcion),
            onTap: () {
              // pop(valor) cierra esta pantalla y envía "valor"
              // a quien hizo el Navigator.push
              Navigator.pop(context, opcion);
            },
          );
        }).toList(),
      ),
    );
  }
}

// =====================================================
// 4. Pantalla de configuración (ruta con nombre simple)
// =====================================================
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: const Center(
        child: Text('Pantalla de configuración (ruta: /settings)'),
      ),
    );
  }
}

// =====================================================
// 5. Pantalla de detalle (recibe argumentos por named route)
// =====================================================
class DetailsPage extends StatelessWidget {
  final String titulo;
  final Color color;

  const DetailsPage({
    super.key,
    required this.titulo,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            titulo,
            style: const TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

// =====================================================
// 6. Pantalla de reemplazo (pushReplacement)
// =====================================================
class ReplacedPage extends StatelessWidget {
  const ReplacedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla reemplazada'),
        automaticallyImplyLeading: false, // sin botón atrás
      ),
      body: const Center(
        child: Text(
          'Esta pantalla reemplazó a HomePage.\n'
          'No hay botón "atrás" porque\n'
          'la pantalla anterior fue eliminada.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

// =====================================================
// 7. Pantalla de "login" (pushAndRemoveUntil)
// =====================================================
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 60),
              const SizedBox(height: 16),
              const Text(
                'Todo el historial anterior fue eliminado.\n'
                'Esto simula una pantalla de login\n'
                'después de un "logout".',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // Vuelve a la raíz "/" y limpia el historial nuevamente
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false,
                  );
                },
                child: const Text('Volver al inicio'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// 8. Contenido del BottomSheet
// =====================================================
class BottomSheetContent extends StatelessWidget {
  const BottomSheetContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.vertical_align_bottom, size: 40),
          const SizedBox(height: 12),
          const Text(
            'Este es un BottomSheet.\n'
            'Aparece sobre la pantalla actual\n'
            'sin reemplazarla.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}