import 'package:flutter/material.dart';

class ConnectionSelectorDialog extends StatelessWidget {
  final VoidCallback onBluetoothTap;
  //final VoidCallback onWifiTap;

  const ConnectionSelectorDialog({
    super.key,
    //required this.onWifiTap,
    required this.onBluetoothTap,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 10,
      backgroundColor: Colors.white,
      child: SizedBox(
        width: 290, // Define el ancho deseado
        height: 260, // Define el alto deseado
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize
                .min, // Para que la ventana flote y se ajuste al contenido
            children: [
              const Text(
                'Seleccionar Conexión',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1D293D),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildOption(
                    icon: Icons.bluetooth,
                    label: 'Bluetooth',
                    color: Colors.blue,
                    onTap: onBluetoothTap,
                  ),
                  /*_buildOption(
                    icon: Icons.wifi,
                    label: 'Wi-Fi',
                    color: Colors.green,
                    onTap: onWifiTap,
                  ),*/
                ],
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Cancelar',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
