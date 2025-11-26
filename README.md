# Tarea 2.1 - Estado Global en Flutter

## Objetivo de aprendizaje
El estudiante comprende e implementa un mecanismo de estado global que permita compartir datos (por ejemplo, nombre de usuario y contraseña) entre distintas pantallas de una aplicación Flutter.

## Instrucciones de la tarea

### 1. Investigue y desarrolle un informe técnico de:

- ¿Qué es el estado global en Flutter?
- ¿Por qué es útil al manejar datos compartidos (como usuario, token o configuración)?
- Mencione al menos 3 formas de manejar estado global (Provider, GetX, Riverpod, setState + clase singleton, etc.).

### 2. Desarrolle una aplicación sencilla con dos pantallas:

- **Pantalla de Login**: el usuario ingresa nombre y contraseña (usando TextField y TextEditingController).
- **Pantalla Principal**: muestra el nombre del usuario logueado, accediendo a las credenciales guardadas en una variable o clase global.
- Realice un video de no mas de 5 a 8 minutos donde explique el funcionamiento, y realice cambios en vivo para mostrar las funcionalidades del estado global.

### 3. El estado (nombre y contraseña) debe almacenarse de manera accesible desde cualquier pantalla usando una de las siguientes opciones:

- Clase Singleton en Dart.
- ChangeNotifier con Provider.
- Otra librería de estado global.

### 4. Requisitos mínimos técnicos:

- Uso de StatefulWidget en al menos una pantalla.
- Navegación entre pantallas con Navigator.push().
- Validación de campos vacíos antes de ingresar.
- Mostrar un SnackBar al iniciar sesión correctamente.
- Muestre su rostro en todo momento en el video
- El video debe realizarse en pantalla completa, es decir, debe de verse la barra de inicio de windows
- Suba el archivo en el drive institucional y agregue el link en el informe.
- Recuerde que si no funcionan los links, se tomará como tarea no realizada.

### 5. Complementario (opcional):

- Permitir cerrar sesión y limpiar el estado global.
- Cambiar color de fondo de acuerdo al usuario.

## RÚBRICA (20 puntos)

| Criterio | Puntos |
|----------|--------|
| Explicación teórica sobre estado global | 5 |
| Aplicación funcional (login y pantalla principal) | 7 |
| Correcta gestión del estado global | 4 |
| Uso adecuado de widgets y navegación | 2 |
| Presentación y orden del código | 2 |
| **Total** | **20** |

## Recursos sugeridos

- Documentación oficial de Flutter: https://docs.flutter.dev/development/data-and-backend/state-mgmt
- Ejemplo de Provider: https://pub.dev/packages/provider
