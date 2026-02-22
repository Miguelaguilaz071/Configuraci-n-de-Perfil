import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Configuración de Perfil',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Controllers para los campos de texto
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  // Variables para mostrar los datos guardados
  String _savedName = '';
  String _savedEmail = '';

  // Mensaje de estado para el usuario
  String _statusMessage = '';

  // Claves para SharedPreferences
  static const String _keyName = 'user_name';
  static const String _keyEmail = 'user_email';

  @override
  void initState() {
    super.initState();
    _loadData(); // Carga automática al abrir la app
  }

  // Cargar datos guardados desde SharedPreferences
  Future<void> _loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final String? name = prefs.getString(_keyName);
    final String? email = prefs.getString(_keyEmail);

    setState(() {
      _savedName = name ?? '';
      _savedEmail = email ?? '';

      // También rellenar los campos de texto con los datos guardados
      _nameController.text = _savedName;
      _emailController.text = _savedEmail;

      if (_savedName.isNotEmpty || _savedEmail.isNotEmpty) {
        _statusMessage = 'Datos cargados correctamente.';
      }
    });
  }

  // Guardar datos en SharedPreferences
  Future<void> _saveData() async {
    final String name = _nameController.text.trim();
    final String email = _emailController.text.trim();

    // Validación básica: no permitir campos vacíos
    if (name.isEmpty || email.isEmpty) {
      setState(() {
        _statusMessage = '⚠️ Por favor, completa todos los campos.';
      });
      return;
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString(_keyName, name);
    await prefs.setString(_keyEmail, email);

    setState(() {
      _savedName = name;
      _savedEmail = email;
      _statusMessage = '✅ Datos guardados exitosamente.';
    });
  }

  // Limpiar datos guardados
  Future<void> _clearData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.remove(_keyName);
    await prefs.remove(_keyEmail);

    setState(() {
      _savedName = '';
      _savedEmail = '';
      _nameController.clear();
      _emailController.clear();
      _statusMessage = '🗑️ Datos eliminados.';
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Configuración de Perfil',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ícono de perfil
            const Icon(
              Icons.account_circle,
              size: 90,
              color: Colors.indigo,
            ),
            const SizedBox(height: 8),
            const Text(
              'Mi Perfil',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 32),

            // Sección: Formulario
            const Text(
              'Editar información',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const Divider(),
            const SizedBox(height: 12),

            // Campo: Nombre
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Nombre',
                hintText: 'Ingresa tu nombre',
                prefixIcon: const Icon(Icons.person, color: Colors.indigo),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.indigo, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Campo: Correo electrónico
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Correo electrónico',
                hintText: 'Ingresa tu correo',
                prefixIcon: const Icon(Icons.email, color: Colors.indigo),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.indigo, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Botón: Guardar
            ElevatedButton.icon(
              onPressed: _saveData,
              icon: const Icon(Icons.save, color: Colors.white),
              label: const Text(
                'Guardar datos',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Botón: Limpiar
            OutlinedButton.icon(
              onPressed: _clearData,
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              label: const Text(
                'Limpiar datos',
                style: TextStyle(fontSize: 16, color: Colors.red),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Mensaje de estado
            if (_statusMessage.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.indigo.shade200),
                ),
                child: Text(
                  _statusMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.indigo,
                  ),
                ),
              ),

            const SizedBox(height: 32),

            // Sección: Datos guardados
            const Text(
              'Datos guardados',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const Divider(),
            const SizedBox(height: 12),

            // Tarjeta de datos guardados
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.shade100,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
                border: Border.all(color: Colors.indigo.shade100),
              ),
              child: _savedName.isEmpty && _savedEmail.isEmpty
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.info_outline, color: Colors.grey),
                        SizedBox(width: 8),
                        Text(
                          'No hay datos guardados aún.',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.person, color: Colors.indigo, size: 20),
                            const SizedBox(width: 10),
                            const Text(
                              'Nombre: ',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                _savedName,
                                style: const TextStyle(fontSize: 15),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            const Icon(Icons.email, color: Colors.indigo, size: 20),
                            const SizedBox(width: 10),
                            const Text(
                              'Correo: ',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                _savedEmail,
                                style: const TextStyle(fontSize: 15),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}