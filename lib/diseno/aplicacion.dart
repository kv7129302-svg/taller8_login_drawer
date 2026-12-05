
import 'package:flutter/material.dart'; // Importa los componentes visuales.
import 'inicio.dart'; // Importa la pantalla Inicio.
import 'perfil.dart'; // Importa la pantalla Perfil.

// Define el color verde claro.
const Color verdeMenu = Color(0xFFB7E4C7);

// Define el color verde oscuro.
const Color verdeMenuOscuro = Color(0xFF267448);

// Crea la pantalla principal de la aplicación.
class Aplicacion extends StatelessWidget {
  // Guarda el nombre recibido desde Login.
  final String usuario;

  // Constructor que recibe el nombre del usuario.
  const Aplicacion({super.key, required this.usuario});

  // Construye la interfaz principal.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual.
    return Scaffold(
      // Establece el fondo blanco.
      backgroundColor: Colors.white,

      // Crea la barra superior.
      appBar: AppBar(
        // Muestra el título.
        title: const Text('Aplicación'),
        // Establece el verde claro.
        backgroundColor: verdeMenu,
        // Define el color de los elementos.
        foregroundColor: Colors.black87,
        // Elimina la sombra.
        elevation: 0,
      ), // Finaliza AppBar.

      // Crea el menú lateral.
      drawer: Drawer(
        // Establece el fondo blanco.
        backgroundColor: Colors.white,
        // Organiza las opciones verticalmente.
        child: ListView(
          // Elimina el espacio superior.
          padding: EdgeInsets.zero,
          // Define las opciones.
          children: [
            // Crea el encabezado del menú.
            DrawerHeader(
              // Establece el fondo verde claro.
              decoration: const BoxDecoration(color: verdeMenu),
              // Organiza los elementos del encabezado.
              child: Column(
                // Alinea el contenido a la izquierda.
                crossAxisAlignment: CrossAxisAlignment.start,
                // Centra el contenido verticalmente.
                mainAxisAlignment: MainAxisAlignment.center,
                // Define los elementos.
                children: [
                  // Muestra el ícono del usuario.
                  const CircleAvatar(
                    // Establece el fondo blanco.
                    backgroundColor: Colors.white,
                    // Define el tamaño.
                    radius: 24,
                    // Muestra el ícono de persona.
                    child: Icon(
                      // Selecciona el ícono.
                      Icons.person,
                      // Establece el color verde oscuro.
                      color: verdeMenuOscuro,
                    ), // Finaliza Icon.
                  ), // Finaliza CircleAvatar.

                  // Agrega espacio.
                  const SizedBox(height: 10),

                  // Muestra el nombre del usuario.
                  Text(
                    // Presenta el nombre recibido.
                    usuario,
                    // Configura el estilo.
                    style: const TextStyle(
                      // Establece el color.
                      color: Colors.black87,
                      // Coloca el texto en negrita.
                      fontWeight: FontWeight.bold,
                      // Define el tamaño.
                      fontSize: 16,
                    ), // Finaliza TextStyle.
                  ), // Finaliza Text.
                ], // Finaliza children.
              ), // Finaliza Column.
            ), // Finaliza DrawerHeader.

            // Crea la opción Inicio.
            ListTile(
              // Muestra el ícono de casa.
              leading: const Icon(
                // Selecciona el ícono.
                Icons.home_outlined,
                // Establece el color verde.
                color: verdeMenuOscuro,
              ), // Finaliza Icon.
              // Muestra el nombre de la opción.
              title: const Text('Inicio'),
              // Ejecuta la navegación.
              onTap: () {
                // Cierra el menú lateral.
                Navigator.pop(context);
                // Abre la pantalla Inicio.
                Navigator.push(
                  // Utiliza el contexto actual.
                  context,
                  // Crea la ruta de navegación.
                  MaterialPageRoute(
                    // Construye la pantalla Inicio.
                    builder: (context) => const InicioScreen(),
                  ), // Finaliza MaterialPageRoute.
                ); // Finaliza Navigator.push.
              }, // Finaliza onTap.
            ), // Finaliza ListTile.

            // Crea la opción Perfil.
            ListTile(
              // Muestra el ícono de usuario.
              leading: const Icon(
                // Selecciona el ícono.
                Icons.person_outline,
                // Establece el color verde.
                color: verdeMenuOscuro,
              ), // Finaliza Icon.
              // Muestra el nombre de la opción.
              title: const Text('Perfil'),
              // Ejecuta la navegación.
              onTap: () {
                // Cierra el menú lateral.
                Navigator.pop(context);
                // Abre la pantalla Perfil.
                Navigator.push(
                  // Utiliza el contexto actual.
                  context,
                  // Crea la ruta de navegación.
                  MaterialPageRoute(
                    // Envía el nombre del usuario a Perfil.
                    builder: (context) => PerfilScreen(usuario: usuario),
                  ), // Finaliza MaterialPageRoute.
                ); // Finaliza Navigator.push.
              }, // Finaliza onTap.
            ), // Finaliza ListTile.

            // Crea la opción Configuración.
            ListTile(
              // Muestra el ícono de configuración.
              leading: const Icon(
                // Selecciona el ícono.
                Icons.settings_outlined,
                // Establece el color verde.
                color: verdeMenuOscuro,
              ), // Finaliza Icon.
              // Muestra el nombre de la opción.
              title: const Text('Configuración'),
              // Ejecuta la acción.
              onTap: () {
                // Cierra el menú lateral.
                Navigator.pop(context);
                // Muestra un mensaje.
                ScaffoldMessenger.of(context).showSnackBar(
                  // Define el mensaje informativo.
                  const SnackBar(
                    content: Text('Configuración seleccionada.'),
                  ), // Finaliza SnackBar.
                ); // Finaliza ScaffoldMessenger.
              }, // Finaliza onTap.
            ), // Finaliza ListTile.

            // Crea la opción Cerrar sesión.
            ListTile(
              // Muestra el ícono de salida.
              leading: const Icon(
                // Selecciona el ícono.
                Icons.logout,
                // Establece el color verde.
                color: verdeMenuOscuro,
              ), // Finaliza Icon.
              // Muestra el nombre de la opción.
              title: const Text('Cerrar sesión'),
              // Ejecuta el cierre de sesión.
              onTap: () {
                // Regresa a la pantalla inicial.
                Navigator.of(context).popUntil((route) => route.isFirst);
              }, // Finaliza onTap.
            ), // Finaliza ListTile.
          ], // Finaliza children.
        ), // Finaliza ListView.
      ), // Finaliza Drawer.

      // Define el contenido principal.
      body: Center(
        // Organiza el contenido verticalmente.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,
          // Define los elementos centrales.
          children: [
            // Muestra el ícono de la aplicación.
            const Icon(
              // Selecciona el ícono de tablero.
              Icons.dashboard_outlined,
              // Define el tamaño.
              size: 55,
              // Establece el color verde oscuro.
              color: verdeMenuOscuro,
            ), // Finaliza Icon.

            // Agrega espacio debajo del ícono.
            const SizedBox(height: 15),

            // Muestra el mensaje de bienvenida.
            const Text(
              // Escribe el mensaje.
              'Bienvenido, usuario',
              // Configura el estilo.
              style: TextStyle(
                // Define el tamaño.
                fontSize: 17,
                // Establece el color.
                color: Colors.black87,
              ), // Finaliza TextStyle.
            ), // Finaliza Text.
          ], // Finaliza children.
        ), // Finaliza Column.
      ), // Finaliza Center.
    ); // Finaliza Scaffold.
  } // Finaliza build.
} // Finaliza Aplicacion.
