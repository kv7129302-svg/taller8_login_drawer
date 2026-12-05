
import 'package:flutter/material.dart'; // Importa los componentes visuales.
import 'aplicacion.dart'; // Importa la pantalla principal.

// Define el color verde claro.
const Color verdeClaro = Color(0xFFB7E4C7);

// Define el color verde oscuro.
const Color verdeOscuro = Color(0xFF267448);

// Crea la pantalla de inicio de sesión.
class Login extends StatefulWidget {
  // Constructor de la pantalla.
  const Login({super.key});

  // Crea el estado de Login.
  @override
  State<Login> createState() => _LoginState();
} // Finaliza Login.

// Define el estado de la pantalla.
class _LoginState extends State<Login> {
  // Controlador del campo usuario.
  final TextEditingController ctrlUsuario = TextEditingController();

  // Controlador del campo contraseña.
  final TextEditingController ctrlContrasena = TextEditingController();

  // Valida los datos ingresados.
  void ingresar() {
    // Comprueba si los datos son correctos.
    if (ctrlUsuario.text.trim() == 'usuario' &&
        ctrlContrasena.text == '1234') {
      // Abre la pantalla principal y envía el nombre del usuario.
      Navigator.push(
        // Utiliza el contexto actual.
        context,
        // Crea la ruta hacia Aplicación.
        MaterialPageRoute(
          // Construye la pantalla y envía el usuario.
          builder: (context) => Aplicacion(
            // Envía el nombre escrito en el Login.
            usuario: ctrlUsuario.text.trim(),
          ), // Finaliza Aplicacion.
        ), // Finaliza MaterialPageRoute.
      ); // Finaliza Navigator.push.
    } else {
      // Muestra un mensaje si los datos son incorrectos.
      ScaffoldMessenger.of(context).showSnackBar(
        // Configura el mensaje de error.
        const SnackBar(
          // Escribe el aviso.
          content: Text('Usuario o contraseña incorrectos.'),
          // Establece el color del mensaje.
          backgroundColor: Colors.red,
        ), // Finaliza SnackBar.
      ); // Finaliza ScaffoldMessenger.
    } // Finaliza la validación.
  } // Finaliza ingresar.

  // Libera los controladores al cerrar la pantalla.
  @override
  void dispose() {
    // Libera el controlador del usuario.
    ctrlUsuario.dispose();

    // Libera el controlador de contraseña.
    ctrlContrasena.dispose();

    // Ejecuta la limpieza del estado.
    super.dispose();
  } // Finaliza dispose.

  // Construye la interfaz del Login.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual.
    return Scaffold(
      // Establece el fondo blanco.
      backgroundColor: Colors.white,

      // Crea la barra superior.
      appBar: AppBar(
        // Muestra el título.
        title: const Text('Login'),
        // Establece el verde claro.
        backgroundColor: verdeClaro,
        // Define el color del título.
        foregroundColor: Colors.black87,
        // Elimina la sombra.
        elevation: 0,
      ), // Finaliza AppBar.

      // Centra el formulario.
      body: Center(
        // Permite desplazarse si falta espacio.
        child: SingleChildScrollView(
          // Agrega espacio alrededor.
          padding: const EdgeInsets.all(25),
          // Organiza los elementos verticalmente.
          child: Column(
            // Estira los elementos horizontalmente.
            crossAxisAlignment: CrossAxisAlignment.stretch,
            // Define los controles del formulario.
            children: [
              // Campo para escribir el usuario.
              TextField(
                // Conecta el controlador.
                controller: ctrlUsuario,
                // Configura el campo.
                decoration: InputDecoration(
                  // Muestra una sugerencia.
                  hintText: 'Usuario',
                  // Configura el borde.
                  border: OutlineInputBorder(
                    // Redondea las esquinas.
                    borderRadius: BorderRadius.circular(8),
                  ), // Finaliza OutlineInputBorder.
                  // Activa el fondo.
                  filled: true,
                  // Establece el fondo gris claro.
                  fillColor: const Color(0xFFF7FAF7),
                ), // Finaliza InputDecoration.
              ), // Finaliza TextField.

              // Agrega espacio entre campos.
              const SizedBox(height: 16),

              // Campo para escribir la contraseña.
              TextField(
                // Conecta el controlador.
                controller: ctrlContrasena,
                // Oculta los caracteres.
                obscureText: true,
                // Configura el campo.
                decoration: InputDecoration(
                  // Muestra una sugerencia.
                  hintText: 'Contraseña',
                  // Configura el borde.
                  border: OutlineInputBorder(
                    // Redondea las esquinas.
                    borderRadius: BorderRadius.circular(8),
                  ), // Finaliza OutlineInputBorder.
                  // Activa el fondo.
                  filled: true,
                  // Establece el fondo gris claro.
                  fillColor: const Color(0xFFF7FAF7),
                ), // Finaliza InputDecoration.
              ), // Finaliza TextField.

              // Agrega espacio antes del botón.
              const SizedBox(height: 25),

              // Crea el botón Ingresar.
              ElevatedButton(
                // Ejecuta la función de validación.
                onPressed: ingresar,
                // Configura el aspecto del botón.
                style: ElevatedButton.styleFrom(
                  // Establece el fondo verde oscuro.
                  backgroundColor: verdeOscuro,
                  // Establece el texto blanco.
                  foregroundColor: Colors.white,
                  // Define la altura.
                  minimumSize: const Size(double.infinity, 48),
                  // Configura los bordes.
                  shape: RoundedRectangleBorder(
                    // Redondea las esquinas.
                    borderRadius: BorderRadius.circular(8),
                  ), // Finaliza RoundedRectangleBorder.
                ), // Finaliza ButtonStyle.
                // Define el texto del botón.
                child: const Text(
                  // Escribe el nombre del botón.
                  'INGRESAR',
                  // Coloca el texto en negrita.
                  style: TextStyle(fontWeight: FontWeight.bold),
                ), // Finaliza Text.
              ), // Finaliza ElevatedButton.
            ], // Finaliza children.
          ), // Finaliza Column.
        ), // Finaliza SingleChildScrollView.
      ), // Finaliza Center.
    ); // Finaliza Scaffold.
  } // Finaliza build.
} // Finaliza _LoginState.
