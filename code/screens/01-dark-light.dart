import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system, // <- esto hace que siga al sistema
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
  // Variable de estado: cuando cambia, se redibuja la pantalla
  int _contador = 0;
  bool _switchValue = false;
  double _sliderValue = 50;
  String _textoIngresado = '';

  void _incrementar() {
    setState(() {
      _contador++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ===== AppBar =====
      appBar: AppBar(title: const Text('Widgets básicos')),

      // ===== Body =====
      body: SingleChildScrollView(
        // permite hacer scroll si el contenido es largo
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----- Text -----
            const Text(
              'Hola, soy un Text',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16), // espacio vertical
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

            // ----- ElevatedButton + contador -----
            Text('Contador: $_contador', style: const TextStyle(fontSize: 18)),
            ElevatedButton(
              onPressed: _incrementar,
              child: const Text('Incrementar'),
            ),
            const SizedBox(height: 16),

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
            const SizedBox(height: 16),

            // ----- Image (desde assets, opcional) -----
            // Image.asset('assets/images/logo.png', height: 100),

            // ----- Card -----
            Card(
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
          ],
        ),
      ),

      // ===== FloatingActionButton =====
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementar,
        tooltip: 'Incrementar',
        child: const Icon(Icons.add),
      ),
    );
  }
}
