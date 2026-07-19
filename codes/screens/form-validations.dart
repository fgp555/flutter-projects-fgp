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
      title: 'Explorador de Formularios',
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
      home: const RegistroForm(),
    );
  }
}

// =====================================================
// FORMULARIO DE REGISTRO
// =====================================================
class RegistroForm extends StatefulWidget {
  const RegistroForm({super.key});

  @override
  State<RegistroForm> createState() => _RegistroFormState();
}

class _RegistroFormState extends State<RegistroForm> {
  // ===== Clave global para validar/guardar el Form =====
  final _formKey = GlobalKey<FormState>();

  // ===== Controladores de texto =====
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _edadController = TextEditingController();

  // ===== Otros valores del formulario =====
  String? _paisSeleccionado;
  bool _aceptaTerminos = false;
  bool _ocultarPassword = true;
  bool _ocultarConfirmPassword = true;

  final List<String> _paises = ['Perú', 'México', 'Colombia', 'Argentina', 'España'];

  @override
  void dispose() {
    // Siempre liberar los controladores
    _nombreController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _telefonoController.dispose();
    _edadController.dispose();
    super.dispose();
  }

  // ===== Función que se ejecuta al enviar el formulario =====
  void _enviarFormulario() {
    // validate() ejecuta TODOS los validators y muestra los errores
    final esValido = _formKey.currentState!.validate();

    if (!esValido) {
      // Si hay errores, no continuar
      return;
    }

    if (!_aceptaTerminos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes aceptar los términos y condiciones')),
      );
      return;
    }

    // Si todo es válido, mostramos los datos
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Registro exitoso'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nombre: ${_nombreController.text}'),
            Text('Email: ${_emailController.text}'),
            Text('Teléfono: ${_telefonoController.text}'),
            Text('Edad: ${_edadController.text}'),
            Text('País: $_paisSeleccionado'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  void _limpiarFormulario() {
    _formKey.currentState!.reset(); // reinicia validators y FormFields
    _nombreController.clear();
    _emailController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    _telefonoController.clear();
    _edadController.clear();
    setState(() {
      _paisSeleccionado = null;
      _aceptaTerminos = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulario de registro')),
      body: Form(
        key: _formKey,
        // autovalidateMode revalida mientras el usuario escribe,
        // después del primer intento de envío
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ----- Nombre -----
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre completo',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (valor) {
                if (valor == null || valor.trim().isEmpty) {
                  return 'El nombre es obligatorio';
                }
                if (valor.trim().length < 3) {
                  return 'Debe tener al menos 3 caracteres';
                }
                return null; // null = sin error
              },
            ),
            const SizedBox(height: 16),

            // ----- Email -----
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Correo electrónico',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (valor) {
                if (valor == null || valor.trim().isEmpty) {
                  return 'El correo es obligatorio';
                }
                // Expresión regular simple para validar formato de email
                final regexEmail = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
                if (!regexEmail.hasMatch(valor.trim())) {
                  return 'Ingresa un correo válido';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // ----- Teléfono -----
            TextFormField(
              controller: _telefonoController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Teléfono',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
                hintText: 'Ej: 987654321',
              ),
              textInputAction: TextInputAction.next,
              validator: (valor) {
                if (valor == null || valor.trim().isEmpty) {
                  return 'El teléfono es obligatorio';
                }
                if (!RegExp(r'^[0-9]{9}$').hasMatch(valor.trim())) {
                  return 'Debe tener 9 dígitos numéricos';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // ----- Edad -----
            TextFormField(
              controller: _edadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                prefixIcon: Icon(Icons.cake),
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (valor) {
                if (valor == null || valor.trim().isEmpty) {
                  return 'La edad es obligatoria';
                }
                final edad = int.tryParse(valor.trim());
                if (edad == null) {
                  return 'Ingresa solo números';
                }
                if (edad < 18) {
                  return 'Debes ser mayor de 18 años';
                }
                if (edad > 120) {
                  return 'Ingresa una edad válida';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // ----- Contraseña -----
            TextFormField(
              controller: _passwordController,
              obscureText: _ocultarPassword,
              decoration: InputDecoration(
                labelText: 'Contraseña',
                prefixIcon: const Icon(Icons.lock),
                border: const OutlineInputBorder(),
                // Botón para mostrar/ocultar contraseña
                suffixIcon: IconButton(
                  icon: Icon(
                    _ocultarPassword ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _ocultarPassword = !_ocultarPassword;
                    });
                  },
                ),
              ),
              textInputAction: TextInputAction.next,
              validator: (valor) {
                if (valor == null || valor.isEmpty) {
                  return 'La contraseña es obligatoria';
                }
                if (valor.length < 6) {
                  return 'Debe tener al menos 6 caracteres';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // ----- Confirmar contraseña -----
            TextFormField(
              controller: _confirmPasswordController,
              obscureText: _ocultarConfirmPassword,
              decoration: InputDecoration(
                labelText: 'Confirmar contraseña',
                prefixIcon: const Icon(Icons.lock_outline),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(
                    _ocultarConfirmPassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _ocultarConfirmPassword = !_ocultarConfirmPassword;
                    });
                  },
                ),
              ),
              textInputAction: TextInputAction.next,
              validator: (valor) {
                if (valor == null || valor.isEmpty) {
                  return 'Confirma tu contraseña';
                }
                // Validación cruzada: comparar con el otro campo
                if (valor != _passwordController.text) {
                  return 'Las contraseñas no coinciden';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // ----- DropdownButtonFormField (sí se valida con Form) -----
            DropdownButtonFormField<String>(
              value: _paisSeleccionado,
              decoration: const InputDecoration(
                labelText: 'País',
                prefixIcon: Icon(Icons.flag),
                border: OutlineInputBorder(),
              ),
              items: _paises.map((pais) {
                return DropdownMenuItem(value: pais, child: Text(pais));
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  _paisSeleccionado = valor;
                });
              },
              validator: (valor) {
                if (valor == null) {
                  return 'Selecciona un país';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // ----- Checkbox de términos y condiciones -----
            // (la validación se maneja manualmente, fuera del Form)
            CheckboxListTile(
              value: _aceptaTerminos,
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              title: const Text('Acepto los términos y condiciones'),
              onChanged: (valor) {
                setState(() {
                  _aceptaTerminos = valor ?? false;
                });
              },
            ),
            const SizedBox(height: 24),

            // ----- Botones -----
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _limpiarFormulario,
                    child: const Text('Limpiar'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _enviarFormulario,
                    child: const Text('Registrarse'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}