import 'package:flutter/material.dart';

class PruebaSettingFrontLight extends StatefulWidget {
  const PruebaSettingFrontLight({super.key});

  @override
  State<PruebaSettingFrontLight> createState() =>
      _PruebaSettingFrontLightState();
}

class _PruebaSettingFrontLightState extends State<PruebaSettingFrontLight> {
  bool encendidas = true;
  double brillo = 80;
  String modo = 'continuo';
  int r = 255, g = 255, b = 200;
  List<Color> paleta = [];
  bool saved = false;

  void _guardar() {
    setState(() => saved = true);
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => saved = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = Color.fromARGB(255, r, g, b);
    final hexStr =
        '#'
        '${r.toRadixString(16).padLeft(2, '0')}'
        '${g.toRadixString(16).padLeft(2, '0')}'
        '${b.toRadixString(16).padLeft(2, '0')}';

    return ListView(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        // ── Preview de luz ──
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

        // ── Toggle encender/apagar ──
        /*_card(
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Encender / Apagar',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  Text(
                    'Activar luces delanteras',
                    style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                  ),
                ],
              ),
              _toggle(
                encendidas,
                (v) => setState(() => encendidas = v),
                const Color(0xFF05DF72),
              ),
            ],
          ),
        ),*/
        //const SizedBox(height: 14),

        // ── Selector RGB ──
        _rgbCard(
          r: r,
          g: g,
          b: b,
          paleta: paleta,
          onRGB: (nr, ng, nb) => setState(() {
            r = nr;
            g = ng;
            b = nb;
          }),
          onGuardar: () =>
              setState(() => paleta.add(Color.fromARGB(255, r, g, b))),
          onSelect: (c) => setState(() {
            r = c.red;
            g = c.green;
            b = c.blue;
          }),
        ),
        const SizedBox(height: 14),

        // ── Brillo ──
        /*_card(
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Brillo',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  Text(
                    '${brillo.round()}%',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFF59E0B),
                    ),
                  ),
                ],
              ),
              Slider(
                value: brillo,
                min: 0,
                max: 100,
                activeColor: const Color(0xFFFBBF24),
                inactiveColor: const Color(0xFFE2E8F0),
                onChanged: (v) => setState(() => brillo = v),
              ),
              const Text(
                'Ajusta la intensidad de las luces delanteras',
                style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
              ),
            ],
          ),
        ),*/
        //const SizedBox(height: 14),

        // ── Modo de iluminación ──
        /*_card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Modo de Iluminación',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
              ),
              const SizedBox(height: 4),
              const Text(
                'Selecciona cómo se comportan las luces',
                style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _modoIlum(
                    '☀️ Continuo',
                    'continuo',
                    modo,
                    (m) => setState(() => modo = m),
                    const Color(0xFFFBBF24),
                    const Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 8),
                  _modoIlum(
                    '✨ Destellos',
                    'destellos',
                    modo,
                    (m) => setState(() => modo = m),
                    const Color(0xFFFBBF24),
                    const Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 8),
                  _modoIlum(
                    '🤖 Auto',
                    'automatico',
                    modo,
                    (m) => setState(() => modo = m),
                    const Color(0xFFFBBF24),
                    const Color(0xFFF59E0B),
                  ),
                ],
              ),
            ],
          ),
        ),*/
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

        _botonGuardar(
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

// ─────────────────────────────────────────────────────────────────────────────
//  Helpers compartidos
// ─────────────────────────────────────────────────────────────────────────────

Widget _card(Widget child) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE2E8F0)),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8),
      ],
    ),
    child: child,
  );
}

/*Widget _toggle(bool value, ValueChanged<bool> onChanged, Color activeColor) {
  return GestureDetector(
    onTap: () => onChanged(!value),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 52,
      height: 28,
      decoration: BoxDecoration(
        color: value ? activeColor : const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(99),
      ),
      child: AnimatedAlign(
        duration: const Duration(milliseconds: 200),
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.all(3),
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(99),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 4),
            ],
          ),
        ),
      ),
    ),
  );
}*/

/*Widget _modoIlum(
  String label,
  String id,
  String actual,
  ValueChanged<String> onChange,
  Color from,
  Color to,
) {
  final activo = actual == id;
  return Expanded(
    child: GestureDetector(
      onTap: () => onChange(id),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: activo ? LinearGradient(colors: [from, to]) : null,
          color: activo ? null : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: activo ? Colors.white : const Color(0xFF64748B),
          ),
        ),
      ),
    ),
  );
}*/

Widget _botonGuardar({
  required Gradient gradient,
  required String label,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 16,
        ),
      ),
    ),
  );
}

// ── Colores predefinidos para el selector RGB ──
const List<Color> _presetsRGB = [
  Color(0xFFFFFFFF), // Blanco
  Color(0xFFFF2020), // Rojo
  Color(0xFF2B7FFF), // Azul
  Color(0xFF00C950), // Verde
  Color(0xFFFBBF24), // Amarillo
  Color(0xFFF6339A), // Rosa
  Color(0xFFFF6900), // Naranja
  Color(0xFFAD46FF), // Violeta
  Color(0xFF00B8DB), // Cyan
  Color(0xFF000000), // Negro / Apagado
];

Widget _rgbCard({
  required int r,
  required int g,
  required int b,
  required List<Color> paleta,
  required void Function(int, int, int) onRGB,
  required VoidCallback onGuardar,
  required void Function(Color) onSelect,
}) {
  return _RGBCard(
    r: r,
    g: g,
    b: b,
    paleta: paleta,
    onRGB: onRGB,
    onGuardar: onGuardar,
    onSelect: onSelect,
  );
}

class _RGBCard extends StatefulWidget {
  final int r, g, b;
  final List<Color> paleta;
  final void Function(int, int, int) onRGB;
  final VoidCallback onGuardar;
  final void Function(Color) onSelect;
  const _RGBCard({
    required this.r,
    required this.g,
    required this.b,
    required this.paleta,
    required this.onRGB,
    required this.onGuardar,
    required this.onSelect,
  });
  @override
  State<_RGBCard> createState() => _RGBCardState();
}

class _RGBCardState extends State<_RGBCard> {
  late int r, g, b;

  @override
  void initState() {
    super.initState();
    r = widget.r;
    g = widget.g;
    b = widget.b;
  }

  @override
  Widget build(BuildContext context) {
    final color = Color.fromARGB(255, r, g, b);
    final hexStr =
        '#'
        '${r.toRadixString(16).padLeft(2, '0')}'
        '${g.toRadixString(16).padLeft(2, '0')}'
        '${b.toRadixString(16).padLeft(2, '0')}';

    return _card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Color RGB',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
              color: Color(0xFF1D293D),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Elige el color de las luces mezclando rojo, verde y azul',
            style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
          ),
          const SizedBox(height: 12),

          // Color actual + botón guardar
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
                  boxShadow: [
                    BoxShadow(color: color.withOpacity(0.5), blurRadius: 16),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Color actual',
                      style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
                    ),
                    Text(
                      hexStr.toUpperCase(),
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'R:$r  G:$g  B:$b',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  widget.onRGB(r, g, b);
                  widget.onGuardar();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFAD46FF), Color(0xFFF6339A)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.add, color: Colors.white, size: 14),
                      SizedBox(width: 4),
                      Text(
                        'Guardar en paleta',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Sliders R G B
          _sliderRGB(
            'R',
            'Rojo',
            r,
            const Color(0xFFEF4444),
            (v) => setState(() {
              r = v;
              widget.onRGB(r, g, b);
            }),
          ),
          _sliderRGB(
            'G',
            'Verde',
            g,
            const Color(0xFF22C55E),
            (v) => setState(() {
              g = v;
              widget.onRGB(r, g, b);
            }),
          ),
          _sliderRGB(
            'B',
            'Azul',
            b,
            const Color(0xFF3B82F6),
            (v) => setState(() {
              b = v;
              widget.onRGB(r, g, b);
            }),
          ),
          const SizedBox(height: 12),

          // Colores rápidos
          const Text(
            'Colores rápidos',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF94A3B8),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _presetsRGB
                .map(
                  (p) => GestureDetector(
                    onTap: () {
                      setState(() {
                        r = p.red;
                        g = p.green;
                        b = p.blue;
                      });
                      widget.onSelect(p);
                    },
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: p,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: r == p.red && g == p.green && b == p.blue
                              ? const Color(0xFF6366F1)
                              : const Color(0xFFE2E8F0),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),

          // Paleta guardada
          if (widget.paleta.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text(
              'Mi paleta guardada',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF94A3B8),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.paleta
                  .map(
                    (c) => GestureDetector(
                      onTap: () {
                        setState(() {
                          r = c.red;
                          g = c.green;
                          b = c.blue;
                        });
                        widget.onSelect(c);
                      },
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: c,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFF818CF8),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(color: c.withOpacity(0.5), blurRadius: 8),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _sliderRGB(
    String letra,
    String nombre,
    int val,
    Color color,
    ValueChanged<int> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(
            width: 14,
            child: Text(
              letra,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 12,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Slider(
              value: val.toDouble(),
              min: 0,
              max: 255,
              activeColor: color,
              inactiveColor: color.withOpacity(0.2),
              onChanged: (v) => onChanged(v.round()),
            ),
          ),
          SizedBox(
            width: 28,
            child: Text(
              '$val',
              style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
