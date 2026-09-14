import 'package:flutter/material.dart';
//import 'dart:math' as math;

/// FrontLightButton es un botón interactivo para controlar la "Luz Delantera".
///
/// Cambia dinámicamente de apariencia según el estado [isLightOn], mostrando
/// un gradiente cálido (amarillo/naranja) al encenderse y tonos neutros al apagarse.
/// Notifica los cambios de estado al widget padre a través del callback [onToggle].
class FrontLightButton extends StatelessWidget {
  final bool isLightOn;
  final Function(bool) onToggle;

  const FrontLightButton({
    super.key,
    required this.isLightOn,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    // Escala del botón adaptada al ancho del dispositivo (entre 40px y 70px)
    final double buttonSize = (screenSize.width * 0.12).clamp(40.0, 60.0);
    final double iconSize =
        buttonSize *
        0.61; // Mantiene la proporción del icono original (40 de 65)

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.noScaling, // Aísla del ajuste de texto del SO
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => onToggle(!isLightOn),
            child: Container(
              width: buttonSize,
              height: buttonSize,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isLightOn
                      ? const [Colors.yellow, Colors.orange]
                      : const [Color(0xFF94A3B8), Color(0xFF64748B)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: isLightOn
                        ? Colors.amber.withOpacity(0.5)
                        : const Color(0xFF64748B).withOpacity(0.5),
                    blurRadius: buttonSize * 0.46,
                    offset: Offset(0, buttonSize * 0.15),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  isLightOn
                      ? Icons.flashlight_on
                      : Icons.flashlight_on_outlined,
                  color: Colors.white,
                  size: iconSize,
                ),
              ),
            ),
          ),
          SizedBox(height: buttonSize * 0.08),
          Text(
            'Luz Delantera',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: (buttonSize * 0.185).clamp(10.0, 13.0),
              fontWeight: FontWeight.bold,
              color: const Color(0xFFFBFCFF),
            ),
          ),
        ],
      ),
    );
  }
}

/*class FrontLightButton extends StatelessWidget {
  const FrontLightButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF94A3B8), Color(0xFF64748B)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.highlight, // Este icono queda muy bien para luces
              color: Colors.white,
              size: 35,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Luz Delantera',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 248, 249, 250),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}*/

// Custom Painter for Front Light Icon
/*class FrontLightIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);

    // Outer circle with opacity
    paint.color = Colors.white.withOpacity(0.3);
    canvas.drawCircle(center, 8, paint);

    // Inner circle filled
    fillPaint.color = Colors.white;
    paint.color = Colors.white;
    canvas.drawCircle(center, 5, fillPaint);
    canvas.drawCircle(center, 5, paint);

    // Light rays
    paint.strokeWidth = 2.5;
    paint.strokeCap = StrokeCap.round;

    final rayLength = 6.0;
    final rayStart = 10.0;

    // 8 rays
    for (int i = 0; i < 8; i++) {
      final angle = (i * math.pi / 4);
      final startX = center.dx + rayStart * math.cos(angle);
      final startY = center.dy + rayStart * math.sin(angle);
      final endX = center.dx + (rayStart + rayLength) * math.cos(angle);
      final endY = center.dy + (rayStart + rayLength) * math.sin(angle);

      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}*/
