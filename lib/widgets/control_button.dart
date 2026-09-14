import 'package:flutter/material.dart';
import 'dart:async';

class ControlButton extends StatefulWidget {
  final String label;
  final String command;
  final Color color;
  final Function(String)
  onCommand; // Callback para enviar el comando al Bluetooth

  const ControlButton({
    super.key,
    required this.label,
    required this.command,
    required this.color,
    required this.onCommand,
  });

  @override
  State<ControlButton> createState() => _ControlButtonState();
}

class _ControlButtonState extends State<ControlButton> {
  Timer? _timer;

  void _startSending() {
    _timer?.cancel();
    // Envío inicial
    widget.onCommand("${widget.command}\n");
    // Bucle cada 100ms
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      widget.onCommand("${widget.command}\n");
    });
  }

  void _stopSending() {
    _timer?.cancel();
    widget.onCommand("S\n"); // Comando de parada
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => _startSending(),
      onPointerUp: (_) => _stopSending(),
      onPointerCancel: (_) => _stopSending(),
      child: ElevatedButton(
        onPressed: () {}, // Se maneja vía Listener
        style: ElevatedButton.styleFrom(
          backgroundColor: widget.color,
          foregroundColor: Colors.white,
          minimumSize: const Size(80, 80),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Text(widget.label, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
