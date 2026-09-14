import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isActive;

  const StatusCard({
    super.key,
    this.title = 'Sistema Activo',
    this.subtitle = 'Listo para usar',
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 225,
      height: 65,
      decoration: BoxDecoration(
        color: const Color(
          0xfffff2f2f2,
        ).withOpacity(0.6), // Corregido: código color válido
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x80FFFFFF), width: 0.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 25,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24.8),
      child: Row(
        children: [
          // Indicador Circular
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: isActive
                    ? [const Color(0xFF05DF72), const Color(0xFF00BC7D)]
                    : [Colors.grey, Colors.grey.shade600],
              ),
            ),
            child: Center(
              child: Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Textos
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF101828),
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF4A5565),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
