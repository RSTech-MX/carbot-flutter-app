import 'package:flutter/material.dart';

/// LeftStickBadge es un componente visual que muestra una etiqueta
/// indicando el "Stick Izquierdo" dentro de la interfaz.
///
/// Incluye un ícono con la letra "L" y un texto descriptivo,
/// ayudando al usuario a identificar el control correspondiente.
class LeftStickBadge extends StatelessWidget {
  const LeftStickBadge({super.key});

  /// Construye el badge del stick izquierdo
  @override
  Widget build(BuildContext context) {
    // Escala del contenedor basada en el ancho de pantalla
    final double screenWidth = MediaQuery.of(context).size.width;
    final double badgeScale = (screenWidth * 0.001).clamp(0.85, 1.0);

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler:
            TextScaler.noScaling, // Bloquea el escalado de fuente del sistema
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 14 * badgeScale,
          vertical: 6 * badgeScale,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2939).withOpacity(0.2),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: const Color(0xFF00D3F3).withOpacity(0.5),
            width: 0.8,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStickIcon(
              'L',
              const Color(0xFF51A2FF),
              const Color(0xFF2B7FFF),
              badgeScale,
            ),
            SizedBox(width: 8 * badgeScale),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'Stick Izquierdo',
                style: TextStyle(
                  fontSize: 14 * badgeScale,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF00D3F3),
                  height: 1.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Construye el ícono pequeño con la letra (L/R)
  Widget _buildStickIcon(
    String letter,
    Color bgColor,
    Color borderColor,
    double scale,
  ) {
    final double iconSize = 20 * scale;

    return Container(
      width: iconSize,
      height: iconSize,
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4 * scale),
        border: Border.all(color: borderColor.withOpacity(0.5), width: 0.8),
      ),
      child: Center(
        child: Text(
          letter,
          style: TextStyle(
            fontSize: 12 * scale,
            fontWeight: FontWeight.bold,
            color: letter == 'L'
                ? const Color(0xFF51A2FF)
                : const Color(0xFF05DF72),
            height: 1.0,
          ),
        ),
      ),
    );
  }
}
