import 'package:flutter/material.dart';

/// RearLightButton es un botón interactivo para controlar las "Luces Traseras".
class RearLightButton extends StatelessWidget {
  final bool isLightOn;
  final Function(bool) onToggle;

  const RearLightButton({
    super.key,
    required this.isLightOn,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    // Tamaño del botón escalado proporcionalmente al ancho de la pantalla
    final double buttonSize = (screenSize.width * 0.12).clamp(40.0, 60.0);
    final double iconSize =
        buttonSize * 0.61; // Mantiene la proporción de 40px sobre 65px

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler
            .noScaling, // Evita la deformación por textos grandes del SO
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
                      ? const [Colors.redAccent, Colors.red]
                      : const [Color(0xFF94A3B8), Color(0xFF64748B)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: isLightOn
                        ? Colors.redAccent.withOpacity(0.5)
                        : const Color(0xFF64748B).withOpacity(0.5),
                    blurRadius: buttonSize * 0.46,
                    offset: Offset(0, buttonSize * 0.15),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  isLightOn ? Icons.lightbulb : Icons.lightbulb_outline,
                  color: Colors.white,
                  size: iconSize,
                ),
              ),
            ),
          ),
          SizedBox(height: buttonSize * 0.08),
          Text(
            'Luces Traseras',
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

/*class RearLightButton extends StatelessWidget {
  const RearLightButton({super.key});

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
              Icons.flare, // Este icono queda muy bien para luces
              color: Colors.white,
              size: 35,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Luz Trasera',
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

// Custom Painter for Rear Light Icon
/*class RearLightIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Left light
    final leftRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(8, 12, 8, 16),
      const Radius.circular(2),
    );
    paint.color = Colors.white.withOpacity(0.3);
    fillPaint.color = Colors.white.withOpacity(0.3);
    canvas.drawRRect(leftRect, fillPaint);
    paint.color = Colors.white;
    canvas.drawRRect(leftRect, paint);

    // Right light
    final rightRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(24, 12, 8, 16),
      const Radius.circular(2),
    );
    paint.color = Colors.white.withOpacity(0.3);
    fillPaint.color = Colors.white.withOpacity(0.3);
    canvas.drawRRect(rightRect, fillPaint);
    paint.color = Colors.white;
    canvas.drawRRect(rightRect, paint);

    // Bright spots
    fillPaint.color = Colors.white;
    canvas.drawCircle(const Offset(12, 16), 2, fillPaint);
    canvas.drawCircle(const Offset(12, 24), 2, fillPaint);
    canvas.drawCircle(const Offset(28, 16), 2, fillPaint);
    canvas.drawCircle(const Offset(28, 24), 2, fillPaint);

    // Connection line
    paint.color = Colors.white.withOpacity(0.5);
    paint.strokeWidth = 2;
    canvas.drawLine(const Offset(16, 20), const Offset(24, 20), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}*/
