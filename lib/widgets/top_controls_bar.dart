import 'package:flutter/material.dart';

/// Widget que representa la barra de controles superior en la pantalla de control.
/// Contiene el botón de menú, el título con degradado, el estado de conexión y el botón de desconexión.
class TopControlBar extends StatelessWidget {
  final bool isConnected;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onConnect;
  final VoidCallback? onDisconnect;

  const TopControlBar({
    super.key,
    required this.isConnected,
    this.onMenuPressed,
    this.onConnect,
    this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: SizedBox(
            height: 54, // Reducido para evitar overflows verticales
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: _buildLeftSection()),
                const SizedBox(width: 8),
                _buildRightSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Sección izquierda: Menú + Título
  Widget _buildLeftSection() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(onTap: onMenuPressed, child: _buildMenuButton()),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    Color(0xFFC27AFF),
                    Color(0xFFFB64B6),
                    Color(0xFF00D3F3),
                  ],
                ).createShader(bounds),
                child: const Text(
                  'RS Tech CarBot',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
              Row(
                children: const [
                  Icon(
                    Icons.radio_button_checked,
                    size: 10,
                    color: Color.fromARGB(255, 172, 225, 234),
                  ),
                  SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      'Dual Stick Controller',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 252, 253, 253),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMenuButton() {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFFC27AFF), Color(0xFFFB64B6), Color(0xFF00D3F3)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: const Icon(Icons.menu, color: Colors.white, size: 26),
    );
  }

  /// Sección derecha: Tarjetas de Estado y Botones de Acción
  Widget _buildRightSection() {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isConnected) _buildConnectedCard() else _buildDesconnectedCard(),
          const SizedBox(width: 8),
          if (!isConnected)
            GestureDetector(onTap: onConnect, child: _buildConnectButton())
          else
            GestureDetector(
              onTap: onDisconnect,
              child: _buildDisconnectButton(),
            ),
        ],
      ),
    );
  }

  Widget _buildConnectedCard() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            const Color(0xFF05DF72).withOpacity(0.8),
            const Color(0xFF00BC7D).withOpacity(0.8),
          ],
        ),
        border: Border.all(color: const Color(0xFF7BF1A8), width: 1.4),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'Conectado',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesconnectedCard() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(255, 221, 85, 55).withOpacity(0.8),
            const Color.fromARGB(255, 240, 98, 9).withOpacity(0.8),
          ],
        ),
        border: Border.all(
          color: const Color.fromARGB(255, 241, 137, 123),
          width: 1.4,
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'Desconectado',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisconnectButton() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color.fromARGB(255, 241, 137, 123),
          width: 1.4,
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.power_settings_new, color: Colors.red, size: 18),
          SizedBox(width: 6),
          Text(
            'Desconectar',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectButton() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue, width: 1.4),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.bluetooth_connected, color: Colors.blue, size: 18),
          SizedBox(width: 6),
          Text(
            'Conectar',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}

/*Widget _buildLogoVisual() {
  return SizedBox(
    width: 56,
    height: 56,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFAD46FF).withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFAD46FF), Color(0xFF764BA2)],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white24, width: 1),
          ),
          child: const Center(
            child: Icon(Icons.gamepad_outlined, color: Colors.white, size: 30),
          ),
        ),
      ],
    ),
  );
}*/
