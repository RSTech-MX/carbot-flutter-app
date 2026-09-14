import 'package:flutter/material.dart';

/// StopButton es un botón de parada de emergencia.
///
/// Permite:
/// - Activar una acción mientras se mantiene presionado
/// - Detener la acción al soltar
/// - Mostrar un diseño visual llamativo tipo "botón de emergencia"
///
/// Es ideal para detener inmediatamente el movimiento de un robot o vehículo.
class StopButton extends StatelessWidget {
  final VoidCallback onStopActive;
  final VoidCallback onStopReleased;

  const StopButton({
    super.key,
    required this.onStopActive,
    required this.onStopReleased,
  });

  /// Construye el botón STOP
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determinamos el diámetro máximo permitido para mantener la proporción
        final double maxDiameter = constraints.maxWidth > 0
            ? constraints.maxWidth
            : 140.0;
        final double size = maxDiameter.clamp(
          90.0,
          140.0,
        ); // Rango de escala controlado

        return Listener(
          onPointerDown: (_) => onStopActive(),
          onPointerUp: (_) => onStopReleased(),
          onPointerCancel: (_) => onStopReleased(),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFB2C36), Color(0xFFE7000B)],
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.25),
                width: size * 0.035,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFB2C36).withOpacity(0.6),
                  blurRadius: size * 0.2,
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.25),
                          Colors.transparent,
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'STOP',
                        style: TextStyle(
                          fontSize:
                              size * 0.22, // Fuente escalar relativa al tamaño
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.0,
                        ),
                      ),
                      SizedBox(height: size * 0.03),
                      Text(
                        'Emergencia',
                        style: TextStyle(
                          fontSize:
                              size * 0.10, // Fuente escalar relativa al tamaño
                          fontWeight: FontWeight.bold,
                          color: Colors.white.withOpacity(0.9),
                          height: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/*class StopButton extends StatelessWidget {
  final VoidCallback onStopActive;
  final VoidCallback onStopReleased;

  const StopButton({
    super.key,
    required this.onStopActive,
    required this.onStopReleased,
  });

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => onStopActive(),
      onPointerUp: (_) => onStopReleased(),
      onPointerCancel: (_) => onStopReleased(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xFFF55F42), Color(0xFFF54C17)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'STOP',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}*/
