import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';
import 'dart:typed_data';

class BluetoothService {
  BluetoothConnection? _connection;

  // Variable para recordar el estado del seguidor
  bool seguidorDeLineasActivo = false;

  // Conectar
  Future<bool> connect(String address) async {
    try {
      // cerrar conexión previa si existe
      if (_connection != null) {
        await _connection!.close();
        _connection = null;
      }

      // Revisar este codigo
      // Cancelar discovery antes de conectar (previene errores de bloqueo)
      /*try {
        await FlutterBluetoothSerial.instance.cancelDiscovery();
      } catch (e) {
        debugPrint('No se pudo cancelar discovery (puede estar ya detenido): $e');
      }

      // Asegurar que el dispositivo está emparejado
      final pairedDevices = await FlutterBluetoothSerial.instance.getBondedDevices();
      final isPaired = pairedDevices.any((d) => d.address == address);

      if (!isPaired) {
        try {
          final paired = await FlutterBluetoothSerial.instance.bondDeviceAtAddress(address);
          if (!paired) {
            print("No se pudo emparejar el dispositivo: $address");
            return false;
          }
        } catch (e) {
          print("Error emparejando dispositivo: $e");
          return false;
        }
      }*/

      _connection = await BluetoothConnection.toAddress(address);
      return true;
    } catch (e) {
      print("Error conectando: $e");
      return false;
    }
  }

  // Enviar datos
  void send(String message) async {
    if (_connection != null && _connection!.isConnected) {
      _connection!.output.add(Uint8List.fromList(message.codeUnits));
      await _connection!.output.allSent;
    } else {
      print("No hay conexión activa");
    }
  }

  // Desconectar
  void disconnect() async {
    try {
      await _connection?.close();
    } catch (e) {
      print("Error al cerrar conexión: $e");
    } finally {
      _connection = null;
    }
  }

  // Estado
  bool get isConnected => _connection?.isConnected ?? false;

  void cambiarModoSeguidor(bool activo) {
    seguidorDeLineasActivo = activo;
    // Enviar 'W' para activar, 'w' para desactivar
    send(activo ? 'W' : 'w');
  }
}
