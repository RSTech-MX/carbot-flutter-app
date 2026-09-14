import 'package:flutter/material.dart';

class ControlGuideSection extends StatefulWidget {
  const ControlGuideSection({super.key});

  @override
  State<ControlGuideSection> createState() => _ControlGuideSectionState();
}

class _ControlGuideSectionState extends State<ControlGuideSection> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF8FAFC), Color(0xFFF9FAFB)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(25.6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '📋 Guía de Controles',
              style: TextStyle(
                color: Color(0xFF101828),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Aprende a usar tu control RC',
              style: TextStyle(color: Color(0xFF4A5565), fontSize: 14),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildControlCard(
                  '↑ ↓',
                  'Panel Izquierdo',
                  'Control de movimiento adelante y atrás',
                  const Color(0xFFEFF6FF),
                  const Color(0xFF1447E6),
                ),
                _buildControlCard(
                  '←→',
                  'Panel Derecho',
                  'Control de giro izquierda y derecha',
                  const Color(0xFFF0FDF4),
                  const Color(0xFF008236),
                ),
                _buildControlCard(
                  '⏹',
                  'Botón STOP',
                  'Detención de emergencia inmediata',
                  const Color(0xFFFEF2F2),
                  const Color(0xFFC10007),
                ),
                _buildControlCard(
                  '☰',
                  'Menu (☰)',
                  'Accede a configuración avanzada',
                  const Color(0xFFFAF5FF),
                  const Color(0xFF8200DB),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlCard(
    String icon,
    String title,
    String description,
    Color bgColor,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: iconColor.withOpacity(0.3), width: 1.6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    icon,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  color: iconColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(color: Color(0xFF364153), fontSize: 14),
          ),
        ],
      ),
    );
  }
}
