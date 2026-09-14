import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app.dart';

/// Punto de entrada principal de la aplicación.
///
/// La función main() es la primera que se ejecuta cuando
/// se inicia la app. Llama a runApp para cargar el widget raíz.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(const MyApp());
}
