import 'package:flutter/material.dart';

class AppColors {
  // Colores base de referencia
  static const Color primary = Color(0xFF102840);
  static const Color secondary = Color.fromRGBO(89, 22, 139, 0.2);
  static const Color accent = Color(0xFF102840);

  // 1. Fondo Original / Clásico (El que usa CarBot por defecto)
  static const BoxDecoration mainBackground = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFF102840),
        Color.fromRGBO(89, 22, 139, 0.2),
        Color(0xFF102840),
      ],
    ),
  );

  // 2. Fondo Neón Multicolor (Morado, Azul y Verde brillante)
  static const BoxDecoration neonMultiBackground = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFF8B5CF6), // Morado
        Color(0xFF3B82F6), // Azul
        Colors.green, // Verde
      ],
    ),
  );

  // 3. Fondo Pizarra / Acentos en Rojo (Gris pizarra con toque carmesí)
  static const BoxDecoration slateRedBackground = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFF475569), // Gris pizarra medio
        Color(0xFF334155), // Gris pizarra oscuro
        Color(0xFFFF2056), // Rojo / Rosa vibrante
      ],
    ),
  );

  // 4. Fondo Cyberpunk / Neón Oscuro (Tonos profundos y morados encendidos)
  static const BoxDecoration cyberpunkBackground = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF0F0C1B), // Azul espacio muy oscuro
        Color(0xFF2E1065), // Morado profundo
        Color(0xFF4C1D95), // Morado vibrante
      ],
    ),
  );
}
