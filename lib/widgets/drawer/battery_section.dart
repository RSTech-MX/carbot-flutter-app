import 'dart:async';
import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart'; // Importante instalar este paquete

class BatterySection extends StatefulWidget {
  const BatterySection({super.key});

  @override
  State<BatterySection> createState() => _BatterySectionState();
}

class _BatterySectionState extends State<BatterySection> {
  final Battery _battery = Battery();

  // Variables para los estados
  int _phoneLevel = 0;
  //final int _vehicleLevel = 62; // Este valor vendría de tu conexión con el carro
  StreamSubscription<BatteryState>? _batterySubscription;

  @override
  void initState() {
    super.initState();
    _initBatteryLogic();
  }

  Future<void> _initBatteryLogic() async {
    // 1. Obtener nivel inicial
    final level = await _battery.batteryLevel;

    // 2. Escuchar cambios en el estado (cargando/descargando)
    // y actualizar el nivel cada vez que cambie
    _batterySubscription = _battery.onBatteryStateChanged.listen((
      BatteryState state,
    ) async {
      final level = await _battery.batteryLevel;
      setState(() {
        _phoneLevel = level;
      });
    });

    setState(() {
      _phoneLevel = level;
    });
  }

  @override
  void dispose() {
    _batterySubscription?.cancel(); // Limpiar el listener
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF7ED), Color(0xFFFFFBEB)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFD6A8), width: 1.6),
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
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFF6900), Color(0xFFFE9A00)],
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                  ),
                  child: const Icon(
                    Icons.battery_charging_full,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Batería',
                  style: TextStyle(
                    color: Color(0xFF101828),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                // Ahora pasamos el nivel real del teléfono
                Expanded(child: _buildBatteryCard('Control', _phoneLevel)),
                //const SizedBox(width: 16),
                // Aquí pasarías la variable que recibas de tu vehículo
                //Expanded(child: _buildBatteryCard('Vehículo', _vehicleLevel)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBatteryCard(String label, int percentage) {
    return Container(
      width: 150,
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFFB86A), width: 1.6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Color(0xFF4A5565), fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            '$percentage%',
            style: const TextStyle(
              color: Color(0xFFF54900),
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: const Color(0xFFFFD6A8),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFFF6900),
              ),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}
