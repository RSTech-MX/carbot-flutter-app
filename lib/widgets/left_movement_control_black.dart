import 'package:flutter/material.dart';
import 'dart:async';

/// LeftMovementControlBlack es un control de movimiento vertical interactivo que detecta
/// movimientos hacia adelante y atrás.
///
/// Envía comandos:
/// - "F" → adelante
/// - "B" → atrás
/// - "S" → detener
///
/// También mantiene el envío continuo del comando mientras
/// el usuario mantiene el joystick en una dirección.
class LeftMovementControlBlack extends StatefulWidget {
  final Function(String) onCommand;

  const LeftMovementControlBlack({super.key, required this.onCommand});

  @override
  State<LeftMovementControlBlack> createState() =>
      _LeftMovementControlBlackState();
}

/// Maneja la lógica, posición y eventos del joystick vertical
class _LeftMovementControlBlackState extends State<LeftMovementControlBlack> {
  double _yOffset = 0;
  String _currentActiveCommand = "S";
  Timer? _timer;

  /// Inicia el envío continuo de comandos
  void _startCommandCycle(String command) {
    _timer?.cancel();
    if (command == "S") return;

    _currentActiveCommand = command;
    widget.onCommand(command);

    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      widget.onCommand(_currentActiveCommand);
    });
  }

  /// Actualiza la posición del joystick y define el comando
  void _updateJoystick(double localY, double baseSize) {
    final double center = baseSize / 2;
    final double driveLimit = baseSize * 0.23;

    double newOffset = localY - center;

    if (newOffset > driveLimit) newOffset = driveLimit;
    if (newOffset < -driveLimit) newOffset = -driveLimit;

    setState(() {
      _yOffset = newOffset;
    });

    String newCommand = "S";
    final double triggerThreshold = driveLimit * 0.4;

    if (_yOffset < -triggerThreshold) {
      newCommand = "F";
    } else if (_yOffset > triggerThreshold) {
      newCommand = "B";
    }

    if (newCommand != _currentActiveCommand) {
      if (newCommand == "S") {
        _stopJoystick();
      } else {
        _startCommandCycle(newCommand);
      }
    }
  }

  /// Detiene el joystick y reinicia estado
  void _stopJoystick() {
    _timer?.cancel();
    setState(() {
      _yOffset = 0;
      _currentActiveCommand = "S";
    });
    widget.onCommand("S");
  }

  /// Libera recursos al destruir el widget
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Construye el joystick principal
  @override
  Widget build(BuildContext context) {
    return _buildJoystick(
      color1: const Color(0xFF51A2FF),
      color2: const Color(0xFF2B7FFF),
      iconData1: Icons.arrow_upward,
      iconData2: Icons.arrow_downward,
      isVertical: true,
    );
  }

  /// Construye la interfaz del joystick
  Widget _buildJoystick({
    required Color color1,
    required Color color2,
    required IconData iconData1,
    required IconData iconData2,
    required bool isVertical,
  }) {
    // Tomamos las dimensiones reales de la pantalla actual
    final screenSize = MediaQuery.of(context).size;

    // El tamaño del joystick será el 45% del ancho de la pantalla,
    // pero limitado estrictamente entre 170 y 240 px para no verse gigante ni minúsculo.
    final double size = (screenSize.width * 0.45).clamp(170.0, 240.0);
    final double handleSize = size * 0.492;

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler
            .noScaling, // Aísla la interfaz de la escala de texto del sistema
      ),
      child: SizedBox(
        width: size,
        height: size,
        child: GestureDetector(
          onPanDown: (details) =>
              _updateJoystick(details.localPosition.dy, size),
          onPanUpdate: (details) =>
              _updateJoystick(details.localPosition.dy, size),
          onPanEnd: (_) => _stopJoystick(),
          onPanCancel: () => _stopJoystick(),
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E2939), Color(0xFF101828)],
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF364153),
                width: size * 0.015,
              ),
              boxShadow: [
                BoxShadow(
                  color: color1.withOpacity(0.3),
                  blurRadius: size * 0.23,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: size * 0.15,
                  spreadRadius: -size * 0.07,
                ),
              ],
            ),
            child: Stack(
              children: [
                if (isVertical)
                  Positioned(
                    left: (size / 2) - 2,
                    top: 0,
                    child: Container(
                      width: 4,
                      height: size,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            color1.withOpacity(0.25),
                            Colors.transparent,
                          ],
                          stops: const [0.0, 0.5, 1.0],
                        ),
                      ),
                    ),
                  ),

                Center(
                  child: Transform.translate(
                    offset: Offset(0, _yOffset),
                    child: Container(
                      width: handleSize,
                      height: handleSize,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [color1, color2]),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                          width: handleSize * 0.031,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: color2.withOpacity(0.8),
                            blurRadius: handleSize * 0.31,
                          ),
                        ],
                      ),
                      child: Center(
                        child: IgnorePointer(
                          ignoring: _currentActiveCommand != "S",
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 150),
                            opacity: _currentActiveCommand == "S" ? 1 : 0,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  iconData1,
                                  color: Colors.white,
                                  size: handleSize * 0.31,
                                ),
                                Icon(
                                  iconData2,
                                  color: Colors.white,
                                  size: handleSize * 0.31,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
