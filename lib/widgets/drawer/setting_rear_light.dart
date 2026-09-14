import 'package:flutter/material.dart';
import 'shared_helpers.dart';

class SettingRearLight extends StatefulWidget {
  final Function(String) sendFn; // Pasamos la función de envío Bluetooth

  const SettingRearLight({super.key, required this.sendFn});

  @override
  State<SettingRearLight> createState() => _SettingRearLightState();
}

class _SettingRearLightState extends State<SettingRearLight> {
  bool encendidas = true;
  double brillo = 80;
  String modo = 'Parpadeo';
  int r = 255, g = 255;
  List<Color> paleta = [];
  bool saved = false;

  // Método auxiliar para enviar el comando de color en tiempo real
  void _enviarColor(int red, int green) {
    widget.sendFn("Y:$red,$green\n");
  }

  void _guardar() {
    setState(() => saved = true);
    // También podemos asegurar el envío al presionar guardar
    _enviarColor(r, g);
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => saved = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = Color.fromARGB(255, r, g, 0);
    final hexStr =
        '#'
        '${r.toRadixString(16).padLeft(2, '0')}'
        '${g.toRadixString(16).padLeft(2, '0')}';

    return ListView(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        // ── Preview de luz ── (Se mantiene igual)
        Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: encendidas
                  ? [color.withOpacity(0.35), const Color(0xFF1E293B)]
                  : [const Color(0xFF1E293B), const Color(0xFF334155)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedOpacity(
                opacity: encendidas ? 1.0 : 0.2,
                duration: const Duration(milliseconds: 300),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 4,
                    ),
                    boxShadow: encendidas
                        ? [
                            BoxShadow(
                              color: color.withOpacity(0.8),
                              blurRadius: 32,
                              spreadRadius: 4,
                            ),
                          ]
                        : [],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    encendidas ? 'Encendidas' : 'Apagadas',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    hexStr.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white54,
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // ── Selector RGB ── (Aquí agregamos el trigger de envío en tiempo real)
        SharedHelpers.rgRearCard(
          r: r,
          g: g,
          paleta: paleta,
          onRG: (nr, ng) {
            setState(() {
              r = nr;
              g = ng;
            });
            _enviarColor(
              nr,
              ng,
            ); // Envía los datos mientras arrastras el slider
          },
          onGuardar: () =>
              setState(() => paleta.add(Color.fromARGB(255, r, g, 0))),
        ),
        const SizedBox(height: 14),

        // ── Aviso ──
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFBEDBFF)),
          ),
          child: const Row(
            children: [
              Icon(Icons.info_outline, color: Color(0xFF2B7FFF), size: 16),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Conecta el dispositivo para controlar las luces en tiempo real',
                  style: TextStyle(color: Color(0xFF1447E6), fontSize: 12),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        SharedHelpers.botonGuardar(
          gradient: LinearGradient(
            colors: saved
                ? [Colors.green, Colors.green.shade700]
                : [const Color(0xFFFBBF24), const Color(0xFFF59E0B)],
          ),
          label: saved ? 'Guardado' : 'Guardar Cambios',
          onTap: _guardar,
        ),
      ],
    );
  }
}
