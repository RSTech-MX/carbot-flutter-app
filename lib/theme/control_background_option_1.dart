import 'package:flutter/material.dart';

class AppColors1 {
  // Colores base
  static const Color primary = Color(0xFF8B5CF6);
  static const Color secondary = Color(0xFF3B82F6);
  static const Color accent = Colors.green;

  // El gradiente que usas para el fondo
  static const BoxDecoration mainBackground = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [primary, secondary],
    ),
  );
}
