import 'package:flutter/material.dart';

/// Widget que muestra un diálogo de confirmación para conectar
/// a un dispositivo Bluetooth.
///
/// Recibe:
/// - deviceName: nombre del dispositivo seleccionado
/// - onConfirm: función que se ejecuta al confirmar la conexión
class ConnectDialog extends StatelessWidget {
  final String deviceName; // Nombre del dispositivo
  final VoidCallback onConfirm; // Acción al confirmar

  /// Constructor del diálogo
  const ConnectDialog({
    super.key,
    required this.deviceName,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Confirmar conexión"),

      // Mensaje dinámico con el nombre del dispositivo
      content: Text("¿Quieres conectar a $deviceName?"),

      // Botones de acción
      actions: [
        // Botón cancelar
        TextButton(
          onPressed: () {
            Navigator.pop(context); // Cerrar diálogo
          },
          child: const Text("Cancelar"),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context); // Cerrar diálogo
            onConfirm(); // Ejecutar conexión
          },
          child: const Text("OK"),
        ),
      ],
    );
  }
}
