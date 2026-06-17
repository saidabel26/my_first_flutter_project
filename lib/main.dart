import 'package:flutter/material.dart';
import 'dart:async';

// Nombre: Said Abel De Oleo Reyes, Matrícula: 2024-1789

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Primera App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const UserProfilePage(),
    );
  }
}

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  late Timer _timer;
  DateTime _currentTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    // Actualiza la fecha y hora cada segundo para que esté "en movimiento"
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancelamos el timer al destruir el widget
    super.dispose();
  }

  String _formatDateTime(DateTime dt) {
    // Formato básico: Mes/Día/Año Hora:Minuto:Segundo AM/PM
    String pad(int n) => n.toString().padLeft(2, '0');
    String period = dt.hour >= 12 ? 'PM' : 'AM';
    int hour12 = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    
    return '${dt.month}/${dt.day}/${dt.year} ${hour12}:${pad(dt.minute)}:${pad(dt.second)} $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Foto de perfil
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[300],
                border: Border.all(color: Colors.blue, width: 3),
              ),
              child: ClipOval(
                // Si la imagen no existe aún, se mostrará un icono de persona por defecto.
                // Reemplaza o comenta el Icon y descomenta Image.asset cuando tengas la foto.
                child: Image.asset(
                  'assets/mi_foto.jpeg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.person,
                      size: 80,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Nombre Completo
            const Text(
              'Said Abel De Oleo Reyes',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            
            // Fecha y Hora en tiempo real
            Text(
              'Fecha y Hora: ${_formatDateTime(_currentTime)}',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.blueGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
