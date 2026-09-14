import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Botón de menú reutilizable con ícono SVG y texto
class MenuButton extends StatelessWidget {
  final String iconPath; // Ruta del ícono SVG
  final String label; // Texto del botón
  final VoidCallback? onTap; // Acción al presionar

  // Constructor del widget MenuButton
  // Sirve para crear el botón pasando el ícono, texto y la acción al presionar
  const MenuButton({
    super.key,
    required this.iconPath,
    required this.label,
    this.onTap,
  });

  // Método build
  // Define la estructura visual del widget
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? () => debugPrint('Click en $label'),
        borderRadius: BorderRadius.circular(20),
        splashColor: Colors.blue.withOpacity(0.2),
        highlightColor: Colors.transparent,
        child: Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: const Color(0xFF1E2933), // tono dark moderno
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                iconPath,
                width: 50,
                height: 50,
                color: const Color(0xFF0082FC), // azul Bluetooth
              ),
              const SizedBox(height: 15),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
