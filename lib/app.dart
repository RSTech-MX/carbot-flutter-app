import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import 'package:flutter/material.dart';
//import '../screens/home_screen.dart';
//import '../screens/permisos_screen.dart';
import '../screens/control_screen.dart';
import '../services/bluetooth_service.dart';

/// Widget principal de la aplicación.
///
/// Se utiliza StatefulWidget porque necesita cargar
/// información externa (archivo JSON) antes de mostrar la interfaz.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Variable que almacenará los textos cargados desde el archivo JSON
  Map<String, dynamic>? _jsonStrings;

  @override
  void initState() {
    super.initState();
    loadJson(); // Se carga el archivo JSON al iniciar la aplicación
  }

  /// Carga el archivo es.json desde la carpeta assets
  /// y lo convierte en un Map para poder acceder a sus valores.
  Future<void> loadJson() async {
    final jsonString = await rootBundle.loadString('assets/es.json');
    setState(() {
      _jsonStrings = jsonDecode(jsonString);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Mientras el JSON no esté cargado, muestra un indicador de carga
    if (_jsonStrings == null) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    // Una vez cargados los textos, construye la aplicación principal
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: _jsonStrings!['app_title'], // Título dinámico desde el JSON
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: ControlScreen(service: BluetoothService()),
      //home: PermissionScreen(strings: _jsonStrings!),
    );
  }
}
