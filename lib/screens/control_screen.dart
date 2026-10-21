import 'package:flutter/material.dart';
import '../services/bluetooth_service.dart';
import 'bluetooth_screen.dart';
//import '../widgets/control_button.dart';
//import '../theme/control_background_option_1.dart';
import '../widgets/top_controls_bar.dart';
import '../widgets/status_card.dart';
import '../widgets/speed_card.dart';
//import '../widgets/left_movement_control.dart';
//import '../widgets/right_movement_control.dart';
//import '../widgets/left_label.dart';
//import '../widgets/right_label.dart';
import '../widgets/left_description.dart';
import '../widgets/right_description.dart';
import '../widgets/stop_button.dart';
import '../widgets/horn_button.dart';
import '../widgets/front_light_button.dart';
import '../widgets/rear_light_button.dart';
import '../widgets/drawer/settings_menu.dart';
import 'dart:async';
import '../widgets/connection_selector_dialog.dart';
//import '../theme/control_background_option_2.dart';
//import 'bluetooth_screen.dart';
import '../widgets/left_movement_control_black.dart';
import '../widgets/right_movement_control_black.dart';
import '../widgets/left_stick_badge.dart';
import '../widgets/right_stick_badge.dart';

class ControlScreen extends StatefulWidget {
  final BluetoothService service;
  const ControlScreen({super.key, required this.service});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  bool isStopped = false;
  double speedValue = 50;
  bool _isFrontLightOn = false;
  bool _isRearLighOn = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // NUEVA VARIABLE PARA EL FONDO DINÁMICO
  BoxDecoration _currentBackground = const BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFF102840),
        Color.fromRGBO(89, 22, 139, 0.2),
        Color(0xFF102840),
      ],
    ),
  );

  // Método para actualizar el fondo desde el menú
  void cambiarFondoApp(BoxDecoration nuevoFondo) {
    setState(() {
      _currentBackground = nuevoFondo;
    });
  }

  // --- NUEVAS VARIABLES PARA LA ANIMACIÓN ---
  bool _showStatusCard = false;
  bool _lastConnectionState = false;
  Timer? _statusTimer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Detectamos si el estado de conexión cambió de false a true
    if (widget.service.isConnected && !_lastConnectionState) {
      _triggerStatusNotification();
    }
    _lastConnectionState = widget.service.isConnected;
  }

  void _triggerStatusNotification() {
    setState(() {
      _showStatusCard = true;
    });

    // Cancelamos cualquier timer anterior y creamos uno nuevo de 3 segundos
    _statusTimer?.cancel();
    _statusTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showStatusCard = false;
        });
      }
    });
  }

  void send(String cmd) {
    if (isStopped && cmd != "S\n") {
      return;
    }
    widget.service.send(cmd);
  }

  @override
  void dispose() {
    _statusTimer?.cancel();
    widget.service.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: SizedBox(
        width: MediaQuery.of(context).size.width * 0.5,
        child: SettingsMenu(
          service: widget.service,
          onSpeedChanged: (newSpeed) {
            setState(() {
              speedValue =
                  newSpeed; // <--- Esto actualiza el SpeedCard al instante
            });
          },
          onBackgroundChanged: (nuevoFondo) {
            cambiarFondoApp(nuevoFondo);
          },
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        //decoration: AppColors2.mainBackground,
        decoration: _currentBackground,
        child: Stack(
          children: [
            /// Aquí es donde agregamos el TopControlsBar
            TopControlBar(
              isConnected: widget.service.isConnected,
              onDisconnect: () {
                widget.service.disconnect();
                setState(() {}); // Refresca el estado visual inmediatamente
              },
              onConnect: () {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (dialogContext) {
                    return ConnectionSelectorDialog(
                      onBluetoothTap: () async {
                        Navigator.pop(
                          dialogContext,
                        ); // Cierra el diálogo usando su contexto local

                        // Abre la pantalla de Bluetooth y espera a que el usuario regrese
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BluetoothScreen(),
                          ),
                        );

                        // Refresca la interfaz principal al volver de la pantalla Bluetooth
                        if (mounted) {
                          setState(() {});
                        }
                      },
                    );
                  },
                );
              },
              onMenuPressed: () {
                _scaffoldKey.currentState?.openDrawer();
              },
            ),

            /// Posicionamiento adaptativo del SpeedCard
            Positioned(
              top:
                  MediaQuery.of(context).size.height *
                  0.05, // 5% del alto de pantalla en lugar de 40px fijos
              left: 0,
              right: 0,
              child: Center(
                child: SpeedCard(
                  speed: speedValue,
                ), // Dejamos que SpeedCard controle su propio tamaño interno
              ),
            ),

            /// StatusCard con animación de entrada y salida
            AnimatedPositioned(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOutBack,
              // Ahora depende de nuestra variable local _showStatusCard
              top: _showStatusCard ? 40 : -100,
              left: 0,
              right: 0,
              child: const Center(child: StatusCard(isActive: true)),
            ),

            /// Badge stick izquierdo
            Positioned(
              left:
                  MediaQuery.of(context).size.width *
                  0.11, // 8% desde el borde izquierdo
              top:
                  MediaQuery.of(context).size.height *
                  0.18, // 10% desde el borde superior
              child: const LeftStickBadge(),
            ),

            /// Badge stick derecho
            Positioned(
              right:
                  MediaQuery.of(context).size.width *
                  0.11, // 8% desde el borde derecho
              top:
                  MediaQuery.of(context).size.height *
                  0.18, // 10% desde el borde superior
              child: const RightStickBadge(),
            ),

            /// Aquí es donde agregamos el LeftMovementControl
            Positioned(
              left:
                  MediaQuery.of(context).size.width *
                  0.05, // ~5% desde el borde izquierdo
              top:
                  MediaQuery.of(context).size.height *
                  0.27, // ~30% desde la parte superior
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: LeftMovementControlBlack(onCommand: send),
              ),
            ),

            /// Aquí es donde agregamos el RightMovementControl
            Positioned(
              right:
                  MediaQuery.of(context).size.width *
                  0.05, // ~5% desde el borde derecho
              top:
                  MediaQuery.of(context).size.height *
                  0.27, // ~30% desde la parte superior
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: RightMovementControlBlack(onCommand: send),
              ),
            ),

            /// LeftDescription (Ubicado justo debajo del LeftMovementControlBlack)
            Positioned(
              left:
                  MediaQuery.of(context).size.width *
                  0.13, // Mismo margen del joystick
              /*width:
                  MediaQuery.of(context).size.width *
                  0.45, // Mismo ancho relativo que el joystick para centrar el texto*/
              top:
                  MediaQuery.of(context).size.height *
                  0.95, // Posición relativa vertical (debajo del stick)
              child: const Center(child: LeftDescription()),
            ),

            /// RightDescription
            Positioned(
              right:
                  MediaQuery.of(context).size.width *
                  0.13, // Mismo margen del joystick
              /*width:
                  MediaQuery.of(context).size.width *
                  0.45, // Mismo ancho relativo que el joystick para centrar el texto*/
              top:
                  MediaQuery.of(context).size.height *
                  0.95, // Posición relativa vertical (debajo del stick)
              child: const Center(child: RightDescription()),
            ),

            /// Posicionamiento adaptativo del StopButton
            Positioned(
              top:
                  MediaQuery.of(context).size.height *
                  0.30, // 30% del alto total de la pantalla
              left: 0,
              right: 0,
              child: Center(
                child: StopButton(
                  onStopActive: () {
                    setState(() => isStopped = true);
                    send("S\n");
                  },
                  onStopReleased: () {
                    setState(() => isStopped = false);
                    send("s\n");
                  },
                ),
              ),
            ),

            /// Posicionamiento adaptable del HornButton centrado horizontalmente
            Positioned(
              left: 0,
              right: 0,
              top:
                  MediaQuery.of(context).size.height *
                  0.77, // Ajuste relativo respecto a la altura
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: HornButton(
                    onPointerDown: () => send("C\n"),
                    onPointerUp: () => send("c\n"),
                  ),
                ),
              ),
            ),

            /// Posicionamiento del FrontLightButton en el panel central
            Positioned(
              left:
                  MediaQuery.of(context).size.width *
                  0.35, // Ubicado hacia la zona central de la pantalla
              top:
                  MediaQuery.of(context).size.height *
                  0.65, // Posición vertical proporcional (~65%)
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: FrontLightButton(
                  isLightOn: _isFrontLightOn,
                  onToggle: (bool nuevoEstado) {
                    setState(() {
                      _isFrontLightOn = nuevoEstado;
                    });
                    send(nuevoEstado ? "D\n" : "d\n");
                  },
                ),
              ),
            ),

            /// Posicionamiento del RearLightButton (alineado desde la derecha)
            Positioned(
              right:
                  MediaQuery.of(context).size.width *
                  0.35, // Porcentaje relativo desde la derecha
              top:
                  MediaQuery.of(context).size.height *
                  0.65, // Proporción vertical simétrica
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: RearLightButton(
                  isLightOn: _isRearLighOn,
                  onToggle: (bool nuevoEstado) {
                    setState(() {
                      _isRearLighOn = nuevoEstado;
                    });
                    send(nuevoEstado ? "T\n" : "t\n");
                  },
                ),
              ),
            ),

            /// Aquí es donde agregamos el RightLabel
            ///Positioned(right: 50, top: 100, child: RightLabel()),

            /// Aquí es donde agregamos el LeftLabel
            ///Positioned(left: 50, top: 100, child: LeftLabel()),
          ],
        ),
      ),
    );
  }

  Widget speedButton(String label, String cmd) {
    return ElevatedButton(
      onPressed: () => send("$cmd\n"),
      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
      child: Text(label, style: const TextStyle(color: Colors.white)),
    );
  }
}
