import 'package:flutter/material.dart';

class SharedHelpers {
  // ─────────────────────────────────────────────────────────────────────────────
  //  Helpers comunes base (Usados por Front y Rear)
  // ─────────────────────────────────────────────────────────────────────────────

  static Widget card(Widget child) {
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

  static Widget botonGuardar({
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

  static Widget sliderRGB(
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

  // ─────────────────────────────────────────────────────────────────────────────
  //  Sección LUCES DELANTERAS (Front - 3 Canales RGB)
  // ─────────────────────────────────────────────────────────────────────────────

  static const List<Color> _presetsRGBFront = [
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

  static Widget rgbFrontCard({
    required int r,
    required int g,
    required int b,
    required List<Color> paleta,
    required void Function(int, int, int) onRGB,
    required VoidCallback onGuardar,
  }) {
    final color = Color.fromARGB(255, r, g, b);
    final hexStr =
        '#'
        '${r.toRadixString(16).padLeft(2, '0')}'
        '${g.toRadixString(16).padLeft(2, '0')}'
        '${b.toRadixString(16).padLeft(2, '0')}';

    return card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Color RGB Delantero',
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
                onTap: onGuardar,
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

          sliderRGB(
            'R',
            'Rojo',
            r,
            const Color(0xFFEF4444),
            (v) => onRGB(v, g, b),
          ),
          sliderRGB(
            'G',
            'Verde',
            g,
            const Color(0xFF22C55E),
            (v) => onRGB(r, v, b),
          ),
          sliderRGB(
            'B',
            'Azul',
            b,
            const Color(0xFF3B82F6),
            (v) => onRGB(r, g, v),
          ),
          const SizedBox(height: 12),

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
            children: _presetsRGBFront
                .map(
                  (p) => GestureDetector(
                    onTap: () => onRGB(p.red, p.green, p.blue),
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

          if (paleta.isNotEmpty) ...[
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
              children: paleta
                  .map(
                    (c) => GestureDetector(
                      onTap: () => onRGB(c.red, c.green, c.blue),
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

  // ─────────────────────────────────────────────────────────────────────────────
  //  Sección LUCES TRASERAS (Rear - 2 Canales RG, el azul es omitido)
  // ─────────────────────────────────────────────────────────────────────────────

  static const List<Color> _presetsRGRead = [
    Color(0xFFFF2020), // Rojo puro
    Color(0xFF00C950), // Verde puro
    Color(0xFFFBBF24), // Amarillo (Rojo + Verde)
    Color(0xFFFF6900), // Naranja
    Color(0xFF854D0E), // Ámbar / Café
    Color(0xFF000000), // Apagado
  ];

  static Widget rgRearCard({
    required int r,
    required int g,
    required List<Color> paleta,
    required void Function(int, int) onRG,
    required VoidCallback onGuardar,
  }) {
    // Forzamos el canal azul a 0 para la previsualización trasera
    final color = Color.fromARGB(255, r, g, 0);
    final hexStr =
        '#'
        '${r.toRadixString(16).padLeft(2, '0')}'
        '${g.toRadixString(16).padLeft(2, '0')}'
        '00';

    return card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Color RG Trasero',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
              color: Color(0xFF1D293D),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Ajusta la mezcla para el parpadeo trasero (Sin canal azul)',
            style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
          ),
          const SizedBox(height: 12),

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
                      'R:$r  G:$g',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onGuardar,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2B7FFF), Color(0xFF00C950)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.add, color: Colors.white, size: 14),
                      SizedBox(width: 4),
                      Text(
                        'Guardar',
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

          // Solo renderizamos Sliders para R y G
          sliderRGB('R', 'Rojo', r, const Color(0xFFEF4444), (v) => onRG(v, g)),
          sliderRGB(
            'G',
            'Verde',
            g,
            const Color(0xFF22C55E),
            (v) => onRG(r, v),
          ),
          const SizedBox(height: 12),

          const Text(
            'Preajustes traseros',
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
            children: _presetsRGRead
                .map(
                  (p) => GestureDetector(
                    onTap: () => onRG(p.red, p.green),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: p,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: r == p.red && g == p.green
                              ? const Color(0xFF2B7FFF)
                              : const Color(0xFFE2E8F0),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),

          if (paleta.isNotEmpty) ...[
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
              children: paleta
                  .map(
                    (c) => GestureDetector(
                      onTap: () => onRG(c.red, c.green),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, c.red, c.green, 0),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFF3B82F6),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(color: c.withOpacity(0.4), blurRadius: 6),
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
}
