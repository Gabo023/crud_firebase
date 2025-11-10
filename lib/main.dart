import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // El archivo que se genera automaticamente
import 'home_page.dart'; // Importamos la pantalla que creamos

void main() async {
  // Asegura que todo esté inicializado antes de correr la app
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Vehículos',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false, // Para quitar la cinta de "Debug"
      // Aquí le decimos que nuestra app empieza en HomePage
      home: const HomePage(),
    );
  }
}
