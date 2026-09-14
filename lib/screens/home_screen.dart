import 'package:flutter/material.dart';
import '../widgets/menu_button.dart';
//import 'bluetooth_screen1.dart';
import 'bluetooth_screen.dart';

// Pantalla principal de la app
class HomeScreen extends StatelessWidget {
  final Map<String, dynamic> strings; // Textos (idioma)

  const HomeScreen({super.key, required this.strings});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // --- CAPA 1: FONDO ---
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromARGB(255, 135, 10, 230), // rgb(89, 22, 139)
                  Color.fromARGB(255, 223, 225, 233), // rgb(28, 57, 142)
                ],
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: Container(
                width:
                    MediaQuery.of(context).size.width * 0.4, // ancho responsivo
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(
                    255,
                    70,
                    110,
                    135,
                  ).withOpacity(0.95),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Texto de bienvenida
                    Text(
                      strings['welcome'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Botón que navega a la pantalla Bluetooth
                    MenuButton(
                      iconPath: 'assets/bluetooth.svg',
                      label: strings['bluetooth'],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BluetoothScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
