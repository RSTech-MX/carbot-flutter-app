import 'package:flutter/material.dart';

class LeftLabel extends StatelessWidget {
  const LeftLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 75.1,
      top: 105.31,
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF51A2FF), Color(0xFF00B8DB)],
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'MOVIMIENTO',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF101828),
              height: 1.4,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
