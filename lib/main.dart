import 'package:flutter/material.dart';
import 'package:album_biblio/views/perfil_usuario.dart';
import 'package:album_biblio/models/album.dart';
import 'package:album_biblio/views/album_vista.dart';
void main() {
  // Función principal que inicia la aplicación con el widget MyApp
  runApp(const MyApp());
}

// Clase principal que define la aplicación completa
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 1. Título de la aplicación
      title: 'Album Biblio', 
      
      // 2. Definición del Tema (colores de la aplicación)
      theme: ThemeData(
        // Usamos un color base (seed color) para generar la paleta de colores del tema.
        // Puedes cambiar Colors.blue por Colors.teal, Colors.orange, etc., para cambiar el esquema.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        // Configuramos el modo visual.
        useMaterial3: true,
      ),
      
      // 3. HOME: La primera ventana o página que se muestra al iniciar la app.
      // Ahora carga directamente el widget PerfilUsuario que acabamos de crear.
      home: AlbumVista(album: albumDePrueba),
    );
  }
}