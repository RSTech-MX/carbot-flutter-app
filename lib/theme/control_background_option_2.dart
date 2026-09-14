import 'package:flutter/material.dart';

class AppColors2 {
  // Colores base
  static const Color primary = Color(0xFF102840);
  static const Color secondary = Color.fromRGBO(89, 22, 139, 0.2);

  // Fondo degradado
  static const BoxDecoration mainBackground = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [primary, secondary, primary],
    ),
  );
}
