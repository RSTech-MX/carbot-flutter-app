import 'package:flutter/material.dart';

class SpeedCard extends StatelessWidget {
  final double speed;
  const SpeedCard({super.key, required this.speed});

  @override
  Widget build(BuildContext context) {
    // Calculamos dimensiones relativas a la pantalla
    final double screenWidth = MediaQuery.of(context).size.width;

    // El ancho de la tarjeta será el 28% de la pantalla, pero limitado entre 95 y 125 px
    final double cardWidth = (screenWidth * 0.28).clamp(95.0, 125.0);
    final double cardHeight = cardWidth * 0.62; // Mantiene la proporción visual

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler
            .noScaling, // Mantiene el texto inmune a la fuente del sistema
      ),
      child: Container(
        width: cardWidth,
        height: cardHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Color(0xFFFFB900), Color(0xFFFF6900)],
          ),
          border: Border.all(color: const Color(0xFFFFB86A), width: 1.4),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '${speed.toInt()}%',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize:
                      cardHeight *
                      0.42, // Tamaño de letra en proporción a la tarjeta
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.0,
                ),
              ),
            ),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'Velocidad',
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: cardHeight * 0.20, // Tamaño de letra en proporción
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.0,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
