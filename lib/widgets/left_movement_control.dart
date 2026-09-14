import 'package:flutter/material.dart';
import 'dart:async'; // Necesario para el Timer

/// Widget que representa el control de movimiento vertical (adelante/atrás).
class LeftMovementControl extends StatefulWidget {
  final Function(String) onCommand;

  const LeftMovementControl({super.key, required this.onCommand});

  @override
  State<LeftMovementControl> createState() => _LeftMovementControlState();
}

class _LeftMovementControlState extends State<LeftMovementControl> {
  double _yOffset = 0; // Controla la posición vertical del joystick
  final double _driveLimit =
      70.0; // Límite máximo de desplazamiento para evitar que se salga del círculo
  String _currentActiveCommand =
      "S"; // "F" para adelante, "B" para atrás, "S" para stop
  Timer? _timer; // Timer para enviar comandos repetidos al ESP32

  // Inicia un ciclo que envía el comando constantemente
  void _startCommandCycle(String command) {
    _timer?.cancel(); // Limpia cualquier timer anterior
    if (command == "S") return;

    _currentActiveCommand = command;
    widget.onCommand(command); // Envía el primero de inmediato

    // Repite el comando cada 100ms para que el ESP32 no se detenga
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      widget.onCommand(_currentActiveCommand);
    });
  }

  /// Actualiza la posición del joystick y determina el comando a enviar
  void _updateJoystick(double localY) {
    double newOffset =
        localY -
        140; // Centra el joystick en la posición (140 es la mitad de 280)

    if (newOffset > _driveLimit)
      newOffset = _driveLimit; // Limita el desplazamiento máximo hacia adelante
    if (newOffset < -_driveLimit)
      newOffset = -_driveLimit; // Limita el desplazamiento máximo hacia atrás

    // Actualiza el estado del joystick
    setState(() {
      _yOffset = newOffset;
    });

    String newCommand = "S";
    if (_yOffset < -25) {
      // Si el joystick se mueve hacia adelante más de 25px, enviamos "F"
      newCommand = "F";
    } else if (_yOffset > 25) {
      // Si el joystick se mueve hacia atrás más de 25px, enviamos "B"
      newCommand = "B";
    }

    // Si el comando cambió (ej. de F a B), reiniciamos el ciclo
    if (newCommand != _currentActiveCommand) {
      _currentActiveCommand = newCommand;
      if (newCommand == "S") {
        _stopJoystick();
      } else {
        _startCommandCycle(newCommand);
      }
    }
  }

  /// Detiene el joystick y envía el comando de stop
  void _stopJoystick() {
    _timer?.cancel();
    setState(() {
      _yOffset = 0;
      _currentActiveCommand = "S";
    });
    widget.onCommand("S");
  }

  @override
  void dispose() {
    _timer?.cancel(); // Limpieza al cerrar la app
    super.dispose();
  }

  /// Construye el widget del control de movimiento vertical
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      height: 280,
      child: GestureDetector(
        onPanDown: (details) => _updateJoystick(
          details.localPosition.dy,
        ), // Inicia el movimiento al tocar el joystick
        onPanUpdate: (details) => _updateJoystick(
          details.localPosition.dy,
        ), // Actualiza el movimiento mientras se arrastra
        onPanEnd: (_) => _stopJoystick(),
        onPanCancel: () => _stopJoystick(),
        child: Stack(
          alignment: Alignment.center,
          children: [
            _buildDecorativeCircle(
              280,
              const Color(0xFFBEDBFF).withOpacity(0.3),
            ),
            _buildDecorativeCircle(
              216,
              const Color(0xFF8EC5FF).withOpacity(0.4),
            ),
            _buildDecorativeCircle(
              152,
              const Color(0xFF8EC5FF).withOpacity(0.5),
            ),

            // JOYSTICK MÓVIL
            Transform.translate(
              offset: Offset(0, _yOffset),
              child: _buildDecorativeCircle(
                110,
                const Color(0xFF51A2FF),
                fillColor: const Color(0xFF51A2FF).withOpacity(0.6),
                child: Icon(
                  _currentActiveCommand == "F"
                      ? Icons.arrow_upward
                      : (_currentActiveCommand == "B"
                            ? Icons.arrow_downward
                            : Icons.radio_button_checked),
                  color: Colors.white,
                  size: 48,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Construye un círculo decorativo con borde y color de fondo opcional
  Widget _buildDecorativeCircle(
    double size,
    Color borderColor, {
    Color fillColor = Colors.transparent,
    Widget? child,
  }) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: fillColor,
        border: Border.all(color: borderColor, width: 4),
      ),
      child: child,
    );
  }
}
