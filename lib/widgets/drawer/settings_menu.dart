import 'package:flutter/material.dart';
import 'menu_header.dart';
import 'speed_control_panel.dart';
//import 'connection_section.dart';
//import 'audio_section.dart';
//import 'controls_section.dart';
import 'battery_section.dart';
import 'control_guide_section.dart';
//import 'action_buttons.dart';
import 'package:rs_tech_carbot/services/bluetooth_service.dart';
import 'Setting_buttons_group.dart';
import 'setting_front_light.dart';
import 'setting_rear_light.dart';
import 'setting_personalization.dart';
import 'setting_background_design.dart';

class SettingsMenu extends StatefulWidget {
  final BluetoothService service;
  final Function(double) onSpeedChanged;
  final Function(BoxDecoration) onBackgroundChanged;
  const SettingsMenu({
    super.key,
    required this.service,
    required this.onSpeedChanged,
    required this.onBackgroundChanged,
  });

  @override
  State<SettingsMenu> createState() => _SettingsMenuState();
}

class _SettingsMenuState extends State<SettingsMenu> {
  // Variable añadida para controlar la vista del panel
  bool _showSpeedPanel = false;
  bool _showGuidePanel = false;
  bool _showPersonalizationPanel = false;
  bool _showLightsFrontPanel = false;
  bool _showLightsRearPanel = false;
  bool _seguidorDeLineasActivo = false;
  bool _showBackgroundPanel = false;

  @override
  void initState() {
    super.initState();
    // Al abrir el drawer, recuperamos el estado guardado en el servicio
    _seguidorDeLineasActivo = widget.service.seguidorDeLineasActivo;
  }

  @override
  Widget build(BuildContext context) {
    // Retornamos el Drawer, pero el diseño va en el Container hijo
    return Drawer(
      backgroundColor: Colors.transparent, // Hacemos transparente el fondo base
      elevation: 0, // Quitamos la sombra por defecto para usar la tuya
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xF2FFFFFF),
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          border: Border.all(color: Colors.white.withOpacity(0.5), width: 1.6),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 50,
              offset: const Offset(0, 25),
            ),
          ],
        ),
        child: SingleChildScrollView(
          // Añadido para que el menú sea scrolleable
          child: Column(
            children: [
              // Header
              MenuHeader(),
              // Settings Sections
              Padding(
                padding: const EdgeInsets.all(5),
                child: Column(
                  children: [
                    // ... tu AnimatedSwitcher anterior o arriba de este ...

                    // Opción recomendada: Switch con Row para un control preciso del espacio
                    /*Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Seguidor de líneas',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          Switch(
                            value: _seguidorDeLineasActivo,
                            activeThumbColor: Colors.white,
                            activeTrackColor: Colors.green,
                            inactiveThumbColor: Colors.grey.shade400,
                            inactiveTrackColor: Colors.grey.shade200,
                            onChanged: (bool value) {
                              setState(() {
                                _seguidorDeLineasActivo = value;
                              });

                              // Opcional: Enviar comando por Bluetooth al ESP32
                              // widget.service.sendMessage(value ? 'LINE_ON' : 'LINE_OFF');
                            },
                          ),
                        ],
                      ),
                    ),*/
                    // Cambiamos dinámicamente entre el grupo de botones y el panel usando AnimatedSwitcher
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: () {
                        if (_showSpeedPanel) {
                          return Column(
                            key: const ValueKey('SpeedPanel'),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _showSpeedPanel = false;
                                  });
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Color(0xFFFF6900),
                                ),
                                label: const Text(
                                  'Volver al menú',
                                  style: TextStyle(
                                    color: Color(0xFFFF6900),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Divider(),
                              // Speed Control Panel
                              SpeedControlPanel(
                                service: widget.service,
                                onChanged: (value) =>
                                    widget.onSpeedChanged(value),
                              ),
                            ],
                          );
                        } else if (_showGuidePanel) {
                          return Column(
                            key: const ValueKey('GuidePanel'),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _showGuidePanel = false;
                                  });
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Color(0xFF2B7FFF),
                                ),
                                label: const Text(
                                  'Volver al menú',
                                  style: TextStyle(
                                    color: Color(0xFF2B7FFF),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Divider(),
                              // Aquí inyectamos el contenido de tu guía
                              ControlGuideSection(),
                            ],
                          );
                        } else if (_showBackgroundPanel) {
                          // <-- 1. PRIMERO evaluamos los fondos
                          return Column(
                            key: const ValueKey('BackgroundPanel'),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _showBackgroundPanel =
                                        false; // Al volver, regresa a personalización
                                  });
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Color(0xFF9064F7),
                                ),
                                label: const Text(
                                  'Volver a Personalización',
                                  style: TextStyle(
                                    color: Color(0xFF9064F7),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Divider(),
                              SettingBackgroundDesign(
                                sendFn: (String comando) {
                                  widget.service.send(comando);
                                },
                                onBackgroundChanged: widget.onBackgroundChanged,
                              ),
                            ],
                          );
                        } else if (_showPersonalizationPanel) {
                          return Column(
                            key: const ValueKey('PersonalizationPanel'),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _showPersonalizationPanel = false;
                                  });
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Color(0xFF2B7FFF),
                                ),
                                label: const Text(
                                  'Volver al menú',
                                  style: TextStyle(
                                    color: Color(0xFF2B7FFF),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Divider(),
                              SettingPersonalization(
                                sendFn: (String comando) {
                                  widget.service.send(comando);
                                },
                                onOpenBackgroundDesign: () {
                                  setState(() {
                                    _showBackgroundPanel = true;
                                  });
                                },
                              ),
                            ],
                          );
                        } else if (_showLightsFrontPanel) {
                          return Column(
                            key: const ValueKey('LightsFrontPanel'),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _showLightsFrontPanel = false;
                                  });
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Color(0xFFFBBF24),
                                ),
                                label: const Text(
                                  'Volver al menú',
                                  style: TextStyle(
                                    color: Color(0xFFFBBF24),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Divider(),
                              // Aquí inyectamos el contenido de tu guía
                              SettingFrontLight(
                                sendFn: (String comando) {
                                  widget.service.send(
                                    comando,
                                  ); // <-- Cambiado a .send() que es tu método real
                                },
                              ),
                            ],
                          );
                        } else if (_showLightsRearPanel) {
                          return Column(
                            key: const ValueKey('LightsRearPanel'),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _showLightsRearPanel = false;
                                  });
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Color(0xFFFB2C36),
                                ),
                                label: const Text(
                                  'Volver al menú',
                                  style: TextStyle(
                                    color: Color(0xFFFB2C36),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Divider(),
                              // Aquí inyectamos el contenido de tu guía
                              SettingRearLight(
                                sendFn: (String comando) {
                                  widget.service.send(
                                    comando,
                                  ); // <-- Cambiado a .send() que es tu método real
                                },
                              ),
                            ],
                          );
                        } else {
                          return Column(
                            key: const ValueKey('MainMenu'),
                            children: [
                              // 1. Switch de 'Seguidor de líneas' colocado en la cima del menú
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 8.0,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: const [
                                        Icon(
                                          Icons
                                              .alt_route_rounded, // <-- Tu icono de seguidor de línea
                                          color: Color(
                                            0xFF10B981,
                                          ), // Verde esmeralda o el color que gustes
                                          size: 30,
                                        ),
                                        SizedBox(
                                          width: 12,
                                        ), // Espaciado entre ícono y texto
                                        Text(
                                          'Seguidor de líneas',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Switch(
                                      value: _seguidorDeLineasActivo,
                                      activeThumbColor: Colors.white,
                                      activeTrackColor: Colors.green,
                                      inactiveThumbColor: Colors.grey.shade400,
                                      inactiveTrackColor: Colors.grey.shade200,
                                      onChanged: (bool value) {
                                        setState(() {
                                          _seguidorDeLineasActivo = value;
                                        });

                                        // 1. Guardamos el estado persistente en el servicio
                                        widget.service.cambiarModoSeguidor(
                                          value,
                                        );

                                        // Enviar instrucción al ESP32
                                        //widget.service.send(value ? 'W' : 'w');
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              const Divider(height: 1),

                              SettingButtonsGroup(
                                key: const ValueKey('ButtonsGroup'),
                                service:
                                    widget.service, // el mismo que ya tienes
                                onSpeedChanged: widget
                                    .onSpeedChanged, // <-- CORRECCIÓN: Agregamos el parámetro faltante aquí
                                onOpenSpeed: () {
                                  setState(() {
                                    _showSpeedPanel = true;
                                  });
                                },
                                onOpenPersonalization: () {
                                  setState(() {
                                    _showPersonalizationPanel = true;
                                  });
                                },
                                onOpenGuide: () {
                                  _showGuidePanel = true;
                                  setState(() {});
                                },
                                onOpenLightsFront: () {
                                  _showLightsFrontPanel = true;
                                  setState(() {});
                                },
                                onOpenLightsRear: () {
                                  _showLightsRearPanel = true;
                                  setState(() {});
                                },
                              ),
                            ],
                          );
                        }
                      }(),
                    ),
                    //const SizedBox(height: 24),
                    //ConnectionSection(),
                    //const SizedBox(height: 24),
                    //AudioSection(),
                    //const SizedBox(height: 24),
                    //ControlsSection(),
                    const SizedBox(height: 24),
                    BatterySection(),
                    //const SizedBox(height: 24),
                    //ControlGuideSection(),
                    //const SizedBox(height: 24),
                    //ActionButtons(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
