# Aplicación de Control Remoto en Automóvil

Aplicación móvil desarrollada en Flutter que permite controlar un automóvil a control remoto mediante una interfaz interactiva.
El sistema está diseñado para ser independiente del método de comunicación, permitiendo usar actualmente Bluetooth serial y en el futuro API REST.

------

## Tecnologías utilizadas

- Flutter  
- Dart  
- flutter_bluetooth_serial  
- permission_handler  
- flutter_svg  

------

## Funcionalidades
- Conexión con el automóvil
- Control de dirección (adelante, atrás, izquierda, derecha)
- Control de velocidad mediante slider
- Botón de parada de emergencia
- Detención automática al soltar controles
- Activación de luces y claxon
- Interfaz adaptable en modo horizontal

------

## Estructura del proyecto

lib/  
├── main.dart  
├── app.dart  
├── screens/  
│   ├── home_screen.dart  
│   ├── control_screen.dart  
│   ├── bluetooth_screen.dart  
│   └── permisos_screen.dart  
├── services/  
│   └── bluetooth_service.dart  
├── widgets/  
│   ├── menu_button.dart  
│   └── connect_dialog.dart  
assets/  
├── es.json  
├── fondo.jpg  
└── bluetooth.svg  

------

## Cómo ejecutar el proyecto

Sigue estos pasos para correr la aplicación:

1. Abre el proyecto en Visual Studio Code.

2. Haz clic derecho sobre el archivo `main.dart`.

3. Selecciona **"Open in Integrated Terminal"** (Abrir en terminal integrada).

4. Ejecuta los siguientes comandos:

```bash
flutter clean
flutter pub get
flutter run
```
------

## Descripción de módulos

### main.dart
Archivo principal de entrada de la aplicación.

Se encarga de:
- Inicializar el entorno de Flutter
- Configurar la orientación de la aplicación en modo horizontal (landscape)
- Ejecutar el widget raíz (MyApp)

Esto permite que la aplicación esté optimizada para el control del automóvil, mejorando la ergonomía del usuario durante su uso.

------

### app.dart

Define el widget principal de la aplicación.

Se utiliza un StatefulWidget ya que requiere cargar información externa antes de construir la interfaz.

Funciones principales:
- Cargar textos dinámicos desde el archivo assets/es.json
- Convertir el JSON en un Map para su uso dentro de la aplicación
- Mostrar un indicador de carga mientras se obtienen los datos
- Configurar el tema general de la aplicación
- Inicializar la pantalla principal (PermissionScreen)

Esto permite que la aplicación sea dinámica y fácilmente configurable, ya que los textos pueden modificarse sin necesidad de cambiar el código fuente.

------

### home_screen.dart

Define la pantalla principal de la aplicación.

Funciones principales:
- Mostrar una interfaz de bienvenida con textos dinámicos desde el archivo JSON
- Presentar un diseño visual con imagen de fondo
- Utilizar un contenedor central responsivo para mejorar la experiencia de usuario
- Navegar a la pantalla de conexión mediante un botón

Incluye:
- Uso del widget reutilizable MenuButton
- Navegación hacia BluetoothScreen
- Estilo visual moderno con fondo e interfaz centrada

Además, incorpora un widget auxiliar (BackgroundImage) encargado de mostrar la imagen de fondo de la aplicación.

------

### permisos_screen.dart

Pantalla encargada de gestionar los permisos necesarios para el uso de Bluetooth en la aplicación.

Funciones principales:
- Verificar si los permisos ya fueron concedidos previamente utilizando SharedPreferences
- Solicitar permisos de Bluetooth y ubicación al usuario
- Mostrar una interfaz informativa antes de solicitar los permisos
- Redirigir automáticamente a la pantalla principal (HomeScreen) si los permisos ya están concedidos

Características:
- Interfaz visual moderna con diseño centrado y gradiente de fondo
- Uso de componentes personalizados como BluetoothCard
- Manejo de estados para mostrar carga mientras se validan permisos
- Persistencia del estado de permisos para mejorar la experiencia del usuario

Además, incluye múltiples CustomPainter para renderizar iconos personalizados (Bluetooth, alerta y confirmación), mejorando la apariencia visual sin depender de imágenes externas.

------

### bluetooth_screen.dart

Pantalla encargada de gestionar la conexión con dispositivos Bluetooth.

Funciones principales:
- Solicitar permisos necesarios (Bluetooth y ubicación)
- Obtener y mostrar la lista de dispositivos previamente emparejados
- Permitir al usuario seleccionar un dispositivo para establecer conexión
- Gestionar la conexión mediante el servicio BluetoothService
- Redirigir a la pantalla de control (ControlScreen) una vez establecida la conexión

Características:
- Uso de ListView para mostrar dispositivos dinámicamente
- Implementación de un cuadro de diálogo (ConnectDialog) para confirmar la conexión
- Manejo de errores y notificaciones mediante SnackBar
- Cancelación de procesos de descubrimiento activos antes de interactuar con dispositivos

Este módulo actúa como intermediario entre el usuario y la capa de comunicación, permitiendo una conexión segura y controlada con el automóvil.

------

### control_screen.dart

Pantalla principal encargada del control del automóvil.

Funciones principales:
- Enviar comandos al dispositivo mediante el servicio BluetoothService
- Permitir el control de dirección del carrito
- Gestionar la desconexión automática al salir de la pantalla

Controles disponibles:
- Adelante (F)
- Atrás (B)
- Izquierda (L)
- Derecha (R)
- Detener (S)

Características:
- Interfaz simple e intuitiva basada en botones
- Envío de comandos en tiempo real al dispositivo
- Uso de un método central (send) para manejar la comunicación
- Liberación de recursos al cerrar la pantalla mediante disconnect()

Este módulo representa la interacción directa del usuario con el automóvil, permitiendo su control remoto de forma sencilla y efectiva.

------

### bluetooth_service.dart

Servicio encargado de gestionar la comunicación mediante Bluetooth Serial.

Funciones principales:
- Establecer conexión con un dispositivo mediante su dirección MAC
- Enviar comandos al dispositivo conectado
- Cerrar la conexión de forma segura
- Verificar el estado actual de la conexión

Características:
- Manejo de una única conexión activa mediante BluetoothConnection
- Validación del estado antes de enviar datos
- Envío de información en formato binario (Uint8List)
- Manejo de errores durante conexión y desconexión

Métodos principales:
- connect(address) → Establece la conexión con el dispositivo
- send(message) → Envía comandos al dispositivo
- disconnect() → Cierra la conexión
- isConnected → Indica si existe una conexión activa

Este módulo actúa como la capa de comunicación entre la aplicación y el automóvil, permitiendo el envío de instrucciones en tiempo real.

------

### connect_dialog.dart

Widget que muestra un cuadro de diálogo para confirmar la conexión a un dispositivo Bluetooth.

Funciones principales:
- Mostrar el nombre del dispositivo seleccionado
- Solicitar confirmación al usuario antes de establecer la conexión
- Ejecutar una acción personalizada al confirmar (onConfirm)

Características:
- Uso de AlertDialog para interacción modal
- Botón de cancelación que cierra el diálogo sin realizar acciones
- Botón de confirmación que ejecuta la lógica de conexión
- Diseño simple y reutilizable

Este componente mejora la experiencia del usuario al evitar conexiones accidentales y proporcionar una confirmación explícita antes de iniciar la comunicación.

------

### menu_button.dart

Widget reutilizable que representa un botón de menú con ícono y texto.

Funciones principales:
- Mostrar un ícono en formato SVG junto con una etiqueta
- Ejecutar una acción al ser presionado (onTap)
- Servir como componente reutilizable en diferentes pantallas

Características:
- Uso de InkWell para detectar interacciones táctiles
- Diseño moderno con bordes redondeados y sombras
- Personalización mediante parámetros (iconPath, label, onTap)
- Integración de íconos SVG mediante flutter_svg

Este componente permite mantener una interfaz consistente y reutilizable dentro de la aplicación, facilitando la navegación y mejorando la experiencia del usuario.