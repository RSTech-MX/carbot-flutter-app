import 'package:flutter/material.dart';

class SettingPersonalization extends StatefulWidget {
  final Function(String) sendFn;
  final VoidCallback
  onOpenBackgroundDesign; // <-- Callback para abrir los fondos

  const SettingPersonalization({
    super.key,
    required this.sendFn,
    required this.onOpenBackgroundDesign,
  });

  @override
  State<SettingPersonalization> createState() => _SettingPersonalizationState();
}

class _SettingPersonalizationState extends State<SettingPersonalization> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        const Text(
          'Diseño de Aplicación',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1D293D),
          ),
        ),
        const SizedBox(height: 16),

        // 1. Botón llamativo para Diseño de Pantalla
        _buildCustomOptionButton(
          titulo: 'Diseño de Pantalla',
          subtitulo: 'Personaliza colores y fondos',
          icono: Icons.wallpaper_rounded,
          from: const Color(0xFF9064F7), // Morado vibrante
          to: const Color(0xFFFF2056), // Rosa/Rojo
          bg: const Color(0xFFFAF5FF),
          border: const Color(0xFFE9D5FF),
          onTap: widget.onOpenBackgroundDesign, // <-- Dispara la apertura aquí
        ),

        const SizedBox(height: 12),

        // 2. Botón llamativo para Joysticks / Joicon
        _buildCustomOptionButton(
          titulo: 'Estilo de JoySticks',
          subtitulo: 'Configura la apariencia del control',
          icono: Icons.sports_esports_rounded,
          from: const Color(0xFF2B7FFF), // Azul brillante
          to: const Color(0xFF00B8DB), // Cian / Celeste
          bg: const Color(0xFFEFF6FF),
          border: const Color(0xFFBEDBFF),
          onTap: () {
            print('Joicons presionado');
          },
        ),
      ],
    );
  }

  Widget _buildCustomOptionButton({
    required String titulo,
    required String subtitulo,
    required IconData icono,
    required Color from,
    required Color to,
    required Color bg,
    required Color border,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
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
              child: Icon(icono, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: Color(0xFF1D293D),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
          ],
        ),
      ),
    );
  }
}
