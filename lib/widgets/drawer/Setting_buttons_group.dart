import 'package:flutter/material.dart';
//import 'speed_control_panel.dart';
import 'package:rs_tech_carbot/services/bluetooth_service.dart';

/// 1. El contenedor que agrupa todos tus botones para limpiar el menú principal
class SettingButtonsGroup extends StatelessWidget {
  final BluetoothService service;
  final Function(double) onSpeedChanged;
  final VoidCallback onOpenSpeed;
  final VoidCallback onOpenLightsFront;
  final VoidCallback onOpenLightsRear;
  final VoidCallback onOpenPersonalization;
  final VoidCallback onOpenGuide;

  const SettingButtonsGroup({
    super.key,
    required this.service,
    required this.onSpeedChanged,
    required this.onOpenSpeed,
    required this.onOpenLightsFront,
    required this.onOpenLightsRear,
    required this.onOpenPersonalization,
    required this.onOpenGuide,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SettingButton(
          nombre: 'Ajuste de Velocidad',
          icono: Icons.bolt,
          from: const Color(0xFFFFB900),
          to: const Color(0xFFFF6900),
          bg: const Color(0xFFFFF7ED),
          border: const Color(0xFFFFD6A8),
          onTap: onOpenSpeed, // <-- Modificado para usar la acción del Drawer
        ),

        SettingButton(
          nombre: 'Luces Delanteras',
          icono: Icons.light,
          from: const Color(0xFFFBBF24),
          to: const Color(0xFFF59E0B),
          bg: const Color(0xFFFFFBEB),
          border: const Color(0xFFFDE68A),
          onTap: onOpenLightsFront,
        ),
        SettingButton(
          nombre: 'Luces Traseras',
          icono: Icons.car_repair,
          from: const Color(0xFFFB2C36),
          to: const Color(0xFFFF2056),
          bg: const Color(0xFFFFF1F2),
          border: const Color(0xFFFFC9C9),
          onTap: onOpenLightsRear,
        ),
        SettingButton(
          nombre: 'Diseño de aplicacion',
          icono: Icons.palette,
          from: const Color.fromARGB(255, 144, 100, 247),
          to: const Color(0xFFFF2056),
          bg: const Color(0xFFFFF1F2),
          border: const Color(0xFFFFC9C9),
          onTap: onOpenPersonalization,
        ),
        SettingButton(
          nombre: 'Guía de Controles',
          icono: Icons.menu_book,
          from: const Color(0xFF2B7FFF),
          to: const Color(0xFF00B8DB),
          bg: const Color(0xFFEFF6FF),
          border: const Color(0xFFBEDBFF),
          onTap: onOpenGuide,
        ),
        /*SettingButton(
          nombre: 'Joysticks',
          icono: Icons.sports_esports,
          from: const Color(0xFF2B7FFF),
          to: const Color(0xFF00B8DB),
          bg: const Color(0xFFEFF6FF),
          border: const Color(0xFFBEDBFF),
          onTap: () {
            print('Joysticks presionado');
          },
        ),*/
      ],
    );
  }
}

/// 2. El molde individual de tu botón estilizado
class SettingButton extends StatelessWidget {
  final String nombre;
  final IconData icono;
  final Color from;
  final Color to;
  final Color bg;
  final Color border;
  final VoidCallback onTap;

  const SettingButton({
    super.key,
    required this.nombre,
    required this.icono,
    required this.from,
    required this.to,
    required this.bg,
    required this.border,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [from, to]),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icono, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 16),
              Text(
                nombre,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                  color: Color(0xFF1D293D),
                ),
              ),
              const Spacer(),
              const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
            ],
          ),
        ),
      ),
    );
  }
}
