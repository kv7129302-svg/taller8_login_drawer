
import 'package:flutter/material.dart'; // Importa los componentes visuales de Flutter.

// Define el color verde claro de la aplicación.
const Color verdeInicio = Color(0xFF8BCB9B);

// Crea la pantalla de Inicio.
class InicioScreen extends StatelessWidget {
  // Constructor de la pantalla Inicio.
  const InicioScreen({super.key});

  // Construye la interfaz de la pantalla.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual de la pantalla.
    return Scaffold(
      // Establece el fondo blanco.
      backgroundColor: Colors.white,

      // Crea la barra superior.
      appBar: AppBar(
        // Muestra el título de la pantalla.
        title: const Text('Inicio'),

        // Establece el color verde claro.
        backgroundColor: verdeInicio,

        // Define el color de los elementos de la barra.
        foregroundColor: Colors.black87,

        // Elimina la sombra de la barra.
        elevation: 0,
      ), // Finaliza AppBar.

      // Centra el contenido de la pantalla.
      body: Center(
        // Organiza el ícono y el texto verticalmente.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,

          // Define los elementos de la pantalla.
          children: [
            // Muestra el ícono de inicio.
            const Icon(
              // Selecciona el ícono de casa.
              Icons.home,

              // Define el tamaño del ícono.
              size: 90,

              // Establece el color verde.
              color: Color(0xFF267448),
            ), // Finaliza Icon.

            // Agrega espacio entre el ícono y el texto.
            const SizedBox(height: 20),

            // Muestra el texto de la pantalla.
            const Text(
              // Escribe el mensaje solicitado en el taller.
              'Pantalla de Inicio',

              // Configura el estilo del texto.
              style: TextStyle(
                // Define el tamaño de letra.
                fontSize: 20,

                // Establece el color del texto.
                color: Colors.black87,

                // Coloca el texto en negrita.
                fontWeight: FontWeight.bold,
              ), // Finaliza TextStyle.
            ), // Finaliza Text.
          ], // Finaliza children.
        ), // Finaliza Column.
      ), // Finaliza Center.
    ); // Finaliza Scaffold.
  } // Finaliza build.
} // Finaliza InicioScreen.
