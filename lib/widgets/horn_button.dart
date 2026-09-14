import 'package:flutter/material.dart';

/// HornButton es un botón interactivo tipo claxon que responde
/// a eventos de presionar y soltar (Listener).
class HornButton extends StatelessWidget {
  final VoidCallback onPointerDown;
  final VoidCallback onPointerUp;

  const HornButton({
    super.key,
    required this.onPointerDown,
    required this.onPointerUp,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    // Escala del botón adaptada al ancho de pantalla (entre 40px y 60px)
    final double buttonSize = (screenSize.width * 0.12).clamp(40.0, 60.0);
    final double iconSize =
        buttonSize * 0.61; // Mantiene la relación de 40px sobre 65px

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.noScaling, // Aísla la escala de fuente del SO
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Listener(
            onPointerDown: (_) => onPointerDown(),
            onPointerUp: (_) => onPointerUp(),
            onPointerCancel: (_) => onPointerUp(),
            child: Container(
              width: buttonSize,
              height: buttonSize,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFBBF24).withOpacity(0.7),
                    blurRadius: buttonSize * 0.46,
                    offset: Offset(0, buttonSize * 0.08),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.campaign_outlined,
                  color: Colors.white,
                  size: iconSize,
                ),
              ),
            ),
          ),
          SizedBox(height: buttonSize * 0.08),
          Text(
            'Claxon',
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

/*class HornButton extends StatelessWidget {
  final VoidCallback onPointerDown;
  final VoidCallback onPointerUp;

  const HornButton({
    super.key,
    required this.onPointerDown,
    required this.onPointerUp,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Listener(
            onPointerDown: (_) => onPointerDown(),
            onPointerUp: (_) => onPointerUp(),
            onPointerCancel: (_) => onPointerUp(),
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(Icons.campaign, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Claxon',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 243, 244, 245),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}*/
