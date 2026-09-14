import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart'; // Librería para Bluetooth
import 'package:permission_handler/permission_handler.dart'; // Librería para manejo de permisos
import '../services/bluetooth_service.dart';
import 'control_screen.dart';
import '../widgets/connect_dialog.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Para mostrar íconos SVG

/// Pantalla para listar dispositivos Bluetooth emparejados y conectar
class BluetoothScreen extends StatefulWidget {
  const BluetoothScreen({super.key});

  @override
  State<BluetoothScreen> createState() => _BluetoothScreenState();
}

/// Estado de la pantalla Bluetooth
class _BluetoothScreenState extends State<BluetoothScreen> {
  List<BluetoothDevice> devices = [];

  @override
  void initState() {
    super.initState();
    init();
  }

  /// Inicializar permisos y obtener dispositivos emparejados
  Future<void> init() async {
    bool granted = await requestPermissions();
    if (!granted) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Permisos requeridos")));
      return;
    }
    await FlutterBluetoothSerial.instance.cancelDiscovery();
    await getDevices();
  }

  /// Obtener dispositivos emparejados
  Future<void> getDevices() async {
    try {
      List<BluetoothDevice> bondedDevices = await FlutterBluetoothSerial
          .instance
          .getBondedDevices();
      setState(() {
        devices = bondedDevices;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error obteniendo dispositivos: $e")),
      );
    }
  }

  /// Construir la interfaz de la pantalla
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            //colors: [Color(0xFF1C398E), Color(0xFF59168B)],
            colors: [
              Color(0xFF102840),
              Color.fromRGBO(89, 22, 139, 0.2),
              Color(0xFF102840),
            ],
          ),
        ),
        child: Center(
          child: Container(
            width: 650,
            constraints: const BoxConstraints(maxHeight: 500),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 50,
                  offset: const Offset(0, 25),
                ),
              ],
            ),
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF101828),
                          ),
                          onPressed: () {
                            if (Navigator.canPop(context)) {
                              Navigator.pop(context);
                            }
                          },
                          tooltip: 'Regresar',
                        ),

                        const SizedBox(width: 8),

                        SizedBox(
                          width: 32,
                          height: 32,
                          child: SvgPicture.asset(
                            'assets/bluetooth.svg',
                            colorFilter: const ColorFilter.mode(
                              Colors.blue,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Dispositivos',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF101828),
                          ),
                        ),
                      ],
                    ),
                    // Botón Escanear (Refrescar)
                    /*GestureDetector(
                      onTap: () => getDevices(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF155DFC),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 16,
                              height: 16,
                                child: CustomPaint(painter: ScanIconPainter()),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Escanear',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),*/
                  ],
                ),
                const SizedBox(height: 24),

                /// Lista dinámica de dispositivos
                Expanded(
                  child: devices.isEmpty
                      ? const Center(
                          child: Text("No hay dispositivos emparejados"),
                        )
                      : ListView.separated(
                          itemCount: devices.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final device = devices[index];
                            return DeviceCard(
                              name: device.name ?? "Dispositivo desconocido",
                              address: device.address,
                              onTap: () => _handleConnect(device),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Manejar la conexión al dispositivo seleccionado
  void _handleConnect(BluetoothDevice device) {
    showDialog(
      context: context,
      builder: (_) => ConnectDialog(
        deviceName: device.name ?? "Sin nombre",
        onConfirm: () async {
          final newService = BluetoothService();
          bool connected = await newService.connect(device.address);

          if (!mounted) return;
          if (connected) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ControlScreen(service: newService),
              ),
            );
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Error al conectar")));
          }
        },
      ),
    );
  }
}

/// Tarjeta personalizada para mostrar cada dispositivo Bluetooth en la lista
class DeviceCard extends StatelessWidget {
  final String name;
  final String address;
  final VoidCallback onTap;

  const DeviceCard({
    super.key,
    required this.name,
    required this.address,
    required this.onTap,
  });

  /// Construir la interfaz de cada tarjeta de dispositivo
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1.6),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDBEAFE),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/bluetooth.svg',
                      colorFilter: const ColorFilter.mode(
                        Colors.blue,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF101828),
                      ),
                    ),
                    Text(
                      address,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6A7282),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF155DFC)),
          ],
        ),
      ),
    );
  }
}

/// Solicitar permisos necesarios para Bluetooth y ubicación
Future<bool> requestPermissions() async {
  final statuses = await [
    Permission.bluetoothConnect,
    Permission.bluetoothScan,
    Permission.location,
  ].request();
  return statuses.values.every((status) => status.isGranted);
}

// CustomPainter para el icono de escanear (WiFi)
/*class ScanIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.33333
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Punto central
    final dotPath = Path();
    dotPath.moveTo(8, 13.3333);
    dotPath.lineTo(8.00667, 13.3333);
    canvas.drawPath(dotPath, paint);

    // Arco interior
    final path1 = Path();
    path1.moveTo(5.66667, 10.9527);
    path1.cubicTo(6.28976, 10.3419, 7.12749, 9.99981, 8, 9.99981);
    path1.cubicTo(8.87251, 9.99981, 9.71024, 10.3419, 10.3333, 10.9527);
    canvas.drawPath(path1, paint);

    // Arco medio
    final path2 = Path();
    path2.moveTo(3.33333, 8.57267);
    path2.cubicTo(4.57953, 7.35115, 6.25498, 6.66695, 8, 6.66695);
    path2.cubicTo(9.74502, 6.66695, 11.4205, 7.35115, 12.6667, 8.57267);
    canvas.drawPath(path2, paint);

    // Arco exterior
    final path3 = Path();
    path3.moveTo(1.33333, 5.88);
    path3.cubicTo(3.16674, 4.24015, 5.54023, 3.33356, 8, 3.33356);
    path3.cubicTo(10.4598, 3.33356, 12.8333, 4.24015, 14.6667, 5.88);
    canvas.drawPath(path3, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}*/
