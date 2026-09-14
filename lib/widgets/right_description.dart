import 'package:flutter/material.dart';

class RightDescription extends StatelessWidget {
  const RightDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    // Escala del texto basada en el ancho del dispositivo
    final double scale = (screenWidth * 0.001).clamp(0.85, 1.1);

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler
            .noScaling, // Bloquea la alteración por fuentes del sistema
      ),
      child: Text(
        'Izquierda / Derecha',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 15 * scale,
          fontWeight: FontWeight.w500,
          color: Color.fromARGB(255, 242, 243, 245),
          height: 1.2,
        ),
      ),
    );
  }
}
