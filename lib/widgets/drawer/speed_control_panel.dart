import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rs_tech_carbot/services/bluetooth_service.dart';
import 'package:rs_tech_carbot/widgets/speed_card.dart';

class SpeedControlPanel extends StatefulWidget {
  final BluetoothService service;
  final Function(double) onChanged;
  const SpeedControlPanel({
    super.key,
    required this.service,
    required this.onChanged,
  });

  @override
  State<SpeedControlPanel> createState() => _SpeedControlPanelState();
}

class _SpeedControlPanelState extends State<SpeedControlPanel> {
  double speedValue = 50;

  @override
  void initState() {
    super.initState();
    _loadSpeed();
  }

  Future<void> _loadSpeed() async {
    final prefs = await SharedPreferences.getInstance();
    double savedSpeed = prefs.getDouble('speed') ?? 50;

    setState(() {
      speedValue = savedSpeed;
    });

    if (widget.service.isConnected) {
      _sendCommand(savedSpeed);
    }
  }

  void _sendCommand(double value) {
    int speed = value.round();

    String command = "";
    if (speed == 50)
      command = "1";
    else if (speed == 75)
      command = "2";
    else if (speed == 100)
      command = "3";

    if (widget.service.isConnected) {
      widget.service.send("$command\n");
    }
  }

  void _handleSpeedChange(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('speed', value);

    _sendCommand(value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 0.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.8),
        child: Column(
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF00D3F3), Color(0xFF2B7FFF)],
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: const Icon(Icons.speed, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Control de Velocidad',
                  style: TextStyle(
                    color: Color(0xFF1D293D),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ✅ DESPUÉS (Lógica correcta de maquetación en Flutter)
            SizedBox(
              width: 300,
              height: 90,
              child: SpeedCard(speed: speedValue),
            ),

            // Pantalla de porcentaje
            /*Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFFB900), Color(0xFFFF6900)],
                ),
                borderRadius: BorderRadius.all(Radius.circular(14)),
              ),
              child: Center(
                child: Text(
                  '${speedValue.toInt()}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),*/
            const SizedBox(height: 24),

            // Slider con saltos en 50, 75 y 100
            SliderTheme(
              data: const SliderThemeData(
                activeTrackColor: Color(0xFF10B981),
                inactiveTrackColor: Color(0xFFE2E8F0),
                thumbColor: Color(0xFF10B981),
                trackHeight: 12,
              ),
              child: Slider(
                value: speedValue,
                min: 50,
                max: 100,
                divisions: 2,
                onChanged: (value) {
                  setState(() {
                    speedValue = value;
                  });
                  // 3. ¡ESTO ES LO MÁS IMPORTANTE!
                  // Avisa hacia arriba que la velocidad cambió
                  widget.onChanged(value);
                },
                onChangeEnd: (value) => _handleSpeedChange(value),
              ),
            ),
            const SizedBox(height: 24),

            // Indicadores de estado (Se ponen naranja según el Slider)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSpeedIndicator('🐢 LENTO', speedValue.round() == 50),
                _buildSpeedIndicator('🏃 MEDIO', speedValue.round() == 75),
                _buildSpeedIndicator('🚀 RÁPIDO', speedValue.round() == 100),
              ],
            ),

            const SizedBox(height: 20),

            // ── Aviso de conexión ──
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFBEDBFF)),
              ),
              child: Row(
                children: [
                  Icon(Icons.power, color: Color(0xFF2B7FFF), size: 16),
                  SizedBox(width: 8),
                  Text(
                    'Conecta el dispositivo para ajustar la velocidad',
                    style: TextStyle(color: Color(0xFF1447E6), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget visual para mostrar qué velocidad está seleccionada
  Widget _buildSpeedIndicator(String label, bool isActive) {
    List<String> parts = label.split(' ');
    String emoji = parts[0];
    String text = parts.length > 1 ? parts[1] : '';

    return Container(
      width: 110,
      height: 84,
      decoration: BoxDecoration(
        gradient: isActive
            ? const LinearGradient(
                colors: [Color(0xFFFFB900), Color(0xFFFF6900)],
              )
            : null,
        color: isActive ? null : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 35), // Emoji GIGANTE
          ),
          Text(
            text,
            style: TextStyle(
              color: isActive ? Colors.white : const Color(0xFF45556C),
              fontSize: 14, // Texto normal
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
