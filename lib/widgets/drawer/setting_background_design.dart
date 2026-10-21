import 'package:flutter/material.dart';
import '../../theme/AppColors.dart';

class SettingBackgroundDesign extends StatelessWidget {
  final Function(String) sendFn;
  final Function(BoxDecoration) onBackgroundChanged;

  const SettingBackgroundDesign({
    super.key,
    required this.sendFn,
    required this.onBackgroundChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Elige el Fondo de la App',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1D293D),
          ),
        ),
        const SizedBox(height: 12),

        // 1. Modo Neón Multicolor
        _buildBackgroundCard(
          titulo: 'Modo Neón Multicolor',
          descripcion: 'Combinación vibrante de morado, azul y verde.',
          colorPreview1: const Color(0xFF8B5CF6),
          colorPreview2: const Color(0xFF3B82F6),
          borderColor: Colors.green,
          onTap: () {
            onBackgroundChanged(AppColors.neonMultiBackground);
          },
        ),

        const SizedBox(height: 12),

        // 2. Fondo Original / Clásico
        _buildBackgroundCard(
          titulo: 'Fondo Original / Clásico',
          descripcion: 'El clásico diseño CarBot con destello morado.',
          colorPreview1: const Color(0xFF102840),
          colorPreview2: const Color.fromRGBO(89, 22, 139, 0.2),
          borderColor: const Color(0xFF102840),
          onTap: () {
            onBackgroundChanged(AppColors.mainBackground);
          },
        ),

        const SizedBox(height: 12),

        // 3. Estilo CarBot Pizarra / Rojo
        _buildBackgroundCard(
          titulo: 'Estilo CarBot Pizarra',
          descripcion: 'Tonos grises metálicos con acentos en rojo.',
          colorPreview1: const Color(0xFF475569),
          colorPreview2: const Color(0xFF334155),
          borderColor: const Color(0xFFFF2056),
          onTap: () {
            onBackgroundChanged(AppColors.slateRedBackground);
          },
        ),

        const SizedBox(height: 12),

        // 4. Estilo Cyberpunk / Neón Oscuro
        _buildBackgroundCard(
          titulo: 'Estilo Cyberpunk Neón',
          descripcion: 'Apariencia futurista con morados profundos y oscuros.',
          colorPreview1: const Color(0xFF0F0C1B),
          colorPreview2: const Color(0xFF2E1065),
          borderColor: const Color(0xFF4C1D95),
          onTap: () {
            onBackgroundChanged(AppColors.cyberpunkBackground);
          },
        ),
      ],
    );
  }

  // Widget visual para cada tarjeta de fondo
  Widget _buildBackgroundCard({
    required String titulo,
    required String descripcion,
    required Color colorPreview1,
    required Color colorPreview2,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Miniatura que simula la vista previa (Preview) del fondo
            Container(
              width: 85,
              height: 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colorPreview1, colorPreview2],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              /*child: const Icon(
                Icons.wallpaper_rounded,
                color: Colors.white54,
                size: 28,
              ),*/
            ),
            const SizedBox(width: 14),
            // Títulos informativos
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: Color(0xFF1D293D),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    descripcion,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.check_circle_outline_rounded,
              color: Color(0xFF94A3B8),
            ),
          ],
        ),
      ),
    );
  }
}
