import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/home_screen.dart';

/// Pantalla encargada de gestionar los permisos necesarios
/// para el uso de Bluetooth en la aplicación.
///
/// Verifica si los permisos ya fueron concedidos previamente,
/// en caso contrario los solicita al usuario.
class PermissionScreen extends StatefulWidget {
  final Map<String, dynamic>? strings; // Textos dinámicos (idioma)

  const PermissionScreen({super.key, this.strings});

  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends State<PermissionScreen> {
  bool _checkingPermission =
      true; // Indica si se está validando el estado inicial

  @override
  void initState() {
    super.initState();
    _checkSavedPermission(); // Verifica permisos guardados al iniciar
  }

  Future<void> _checkSavedPermission() async {
    final prefs = await SharedPreferences.getInstance();
    final alreadyGranted =
        prefs.getBool('bluetooth_permissions_granted') ?? false;

    // Si ya se concedieron, navegar directamente a Home
    if (alreadyGranted) {
      _goToHome();
      return;
    }

    // Si no, mostrar pantalla de permisos
    setState(() {
      _checkingPermission = false;
    });
  }

  /// Solicita permisos de Bluetooth y ubicación al usuario
  Future<bool> requestPermissions() async {
    try {
      final statuses = await [
        Permission.bluetoothScan,
        Permission.bluetoothConnect,
        Permission.location,
      ].request();

      // Verifica que todos los permisos estén concedidos
      return statuses.values.every((status) => status.isGranted);
    } catch (e) {
      debugPrint('Error solicitando permisos: $e');
      return false;
    }
  }

  /// Navega a la pantalla principal (HomeScreen)
  void _goToHome() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(strings: widget.strings ?? {}),
      ),
    );
  }

  /// Maneja la acción del botón "Conceder permisos"
  Future<void> _handleGrantPermissions() async {
    final granted = await requestPermissions();

    if (granted) {
      final prefs = await SharedPreferences.getInstance();

      // Guardar estado de permisos concedidos
      await prefs.setBool('bluetooth_permissions_granted', true);

      _goToHome();
    } else {
      if (!mounted) return;

      // Mostrar mensaje si no se conceden permisos
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Permisos requeridos')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Mostrar loader mientras se verifica estado inicial
    if (_checkingPermission) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Pantalla principal de permisos
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 223, 225, 233), // rgb(28, 57, 142)
              Color.fromARGB(255, 135, 10, 230), // rgb(89, 22, 139)
            ],
          ),
        ),
        child: Center(child: BluetoothCard(onGrant: _handleGrantPermissions)),
      ),
    );
  }
}

/// Tarjeta visual que muestra la información de permisos
/// y el botón para concederlos.
class BluetoothCard extends StatelessWidget {
  final VoidCallback onGrant; // Acción al presionar el botón

  const BluetoothCard({super.key, required this.onGrant});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 400,
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color.fromARGB(255, 1, 13, 33),
          width: 1,
        ),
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            // Icono de Bluetooth
            Container(
              width: 90.158,
              height: 90.158,
              decoration: BoxDecoration(
                color: const Color(0xFFDBEAFE),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: CustomPaint(
                  size: const Size(32, 58.7656),
                  painter: BluetoothIconPainter(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Título
            const Text(
              'Control Remoto Bluetooth',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF101828),
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // Descripción
            const SizedBox(
              width: 365,
              child: Text(
                'Esta aplicación necesita permisos de Bluetooth para conectarse a tu dispositivo',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.normal,
                  color: Color(0xFF4A5565),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 10),

            // Alerta amarilla
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(13.5),
              decoration: BoxDecoration(
                color: const Color(0xFFFEFCE8),
                border: Border.all(
                  color: const Color.fromARGB(255, 162, 162, 99),
                  width: 0.8,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icono de alerta
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: CustomPaint(
                      size: const Size(15, 15),
                      painter: AlertIconPainter(),
                    ),
                  ),

                  const SizedBox(width: 9),

                  // Texto de la alerta
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Permisos requeridos',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF894B00),
                            height: 1.43,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Sin permisos de Bluetooth no será posible escanear ni conectar dispositivos',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                            color: Color(0xFFA65F00),
                            height: 1.43,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Botón
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: onGrant,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF155DFC),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(20, 20),
                      painter: CheckIconPainter(),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Conceder permisos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom painter para el icono de Bluetooth
class BluetoothIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF155DFC)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.34231
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    // Escalar el path a las dimensiones correctas
    final scaleX = size.width / 32.0537;
    final scaleY = size.height / 58.7656;

    path.moveTo(2.67115 * scaleX, 16.027 * scaleY);
    path.lineTo(29.3826 * scaleX, 42.7386 * scaleY);
    path.lineTo(16.0269 * scaleX, 56.0943 * scaleY);
    path.lineTo(16.0269 * scaleX, 2.67123 * scaleY);
    path.lineTo(29.3826 * scaleX, 16.027 * scaleY);
    path.lineTo(2.67115 * scaleX, 42.7386 * scaleY);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom painter para el icono de alerta
class AlertIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD08700)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.66667
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(16.6667, 10.8333);
    path.cubicTo(16.6667, 15, 13.75, 17.0833, 10.2833, 18.2917);
    path.cubicTo(10.1018, 18.3532, 9.90461, 18.3502, 9.725, 18.2833);
    path.cubicTo(6.25, 17.0833, 3.33333, 15, 3.33333, 10.8333);
    path.lineTo(3.33333, 5);
    path.cubicTo(3.33333, 4.77899, 3.42113, 4.56703, 3.57741, 4.41074);
    path.cubicTo(3.73369, 4.25446, 3.94565, 4.16667, 4.16667, 4.16667);
    path.cubicTo(5.83333, 4.16667, 7.91667, 3.16667, 9.36667, 1.9);
    path.cubicTo(9.54321, 1.74917, 9.76779, 1.66629, 10, 1.66629);
    path.cubicTo(10.2322, 1.66629, 10.4568, 1.74917, 10.6333, 1.9);
    path.cubicTo(12.0917, 3.175, 14.1667, 4.16667, 15.8333, 4.16667);
    path.cubicTo(16.0543, 4.16667, 16.2663, 4.25446, 16.4226, 4.41074);
    path.cubicTo(16.5789, 4.56703, 16.6667, 4.77899, 16.6667, 5);
    path.lineTo(16.6667, 10.8333);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom painter para el icono de check/bluetooth en el botón
class CheckIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.66667
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(5.83333, 5.83333);
    path.lineTo(14.1667, 14.1667);
    path.lineTo(10, 18.3333);
    path.lineTo(10, 1.66667);
    path.lineTo(14.1667, 5.83333);
    path.lineTo(5.83333, 14.1667);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
