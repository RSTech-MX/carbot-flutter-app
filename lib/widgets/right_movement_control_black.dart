import 'package:flutter/material.dart';
import 'dart:async';

/// RightJoystick representa un joystick horizontal interactivo
/// que detecta movimientos izquierda/derecha del usuario.
///
/// Envía comandos:
/// - "L" → izquierda
/// - "R" → derecha
/// - "S" → detener
///
/// Además, mantiene el envío continuo del comando mientras
/// el usuario mantiene el joystick en una dirección.
class RightMovementControlBlack extends StatefulWidget {
  final Function(String) onCommand;

  const RightMovementControlBlack({super.key, required this.onCommand});

  @override
  State<RightMovementControlBlack> createState() =>
      _RightMovementControlBlackState();
}

/// Estado que controla la lógica, posición y eventos del joystick
class _RightMovementControlBlackState extends State<RightMovementControlBlack> {
  double _xOffset = 0;
  String _currentActiveCommand = "S";
  Timer? _timer;

  void _startCommandCycle(String command) {
    _timer?.cancel();
    if (command == "S") return;

    _currentActiveCommand = command;
    widget.onCommand(command);

    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      widget.onCommand(_currentActiveCommand);
    });
  }

  /// Actualiza la posición del joystick y determina el comando
  void _updateJoystick(double localX, double baseSize) {
    final double center = baseSize / 2;
    final double driveLimit = baseSize * 0.23;

    double newOffset = localX - center;

    if (newOffset > driveLimit) newOffset = driveLimit;
    if (newOffset < -driveLimit) newOffset = -driveLimit;

    setState(() {
      _xOffset = newOffset;
    });

    String newCommand = "S";
    final double triggerThreshold = driveLimit * 0.4;

    if (_xOffset < -triggerThreshold) {
      newCommand = "R";
    } else if (_xOffset > triggerThreshold) {
      newCommand = "L";
    }

    if (newCommand != _currentActiveCommand) {
      if (newCommand == "S") {
        _stopJoystick();
      } else {
        _startCommandCycle(newCommand);
      }
    }
  }

  /// Detiene el joystick y reinicia su estado
  void _stopJoystick() {
    _timer?.cancel();
    setState(() {
      _xOffset = 0;
      _currentActiveCommand = "S";
    });
    widget.onCommand("S");
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Construye el joystick principal
  @override
  Widget build(BuildContext context) {
    return _buildJoystick(
      color1: const Color(0xFF05DF72),
      color2: const Color(0xFF00C950),
      iconData1: Icons.arrow_back,
      iconData2: Icons.arrow_forward,
      isVertical: false,
    );
  }

  /// Construye la UI completa del joystick
  Widget _buildJoystick({
    required Color color1,
    required Color color2,
    required IconData iconData1,
    required IconData iconData2,
    required bool isVertical,
  }) {
    final screenSize = MediaQuery.of(context).size;

    // Escala del 45% del ancho de la pantalla, con un rango de 170px a 220px
    final double size = (screenSize.width * 0.45).clamp(170.0, 240.0);
    final double handleSize = size * 0.492;

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: SizedBox(
        width: size,
        height: size,
        child: GestureDetector(
          onPanDown: (details) =>
              _updateJoystick(details.localPosition.dx, size),
          onPanUpdate: (details) =>
              _updateJoystick(details.localPosition.dx, size),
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
                if (!isVertical)
                  Positioned(
                    left: 0,
                    top:
                        (size / 2) -
                        2, // Centrado dinámico de la línea horizontal
                    child: Container(
                      width: size,
                      height: 4,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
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
                    offset: Offset(_xOffset, 0),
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
                            child: Row(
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
