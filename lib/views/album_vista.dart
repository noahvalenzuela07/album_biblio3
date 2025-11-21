import 'package:flutter/material.dart';
// Importamos el modelo de datos que acabamos de crear
import 'package:album_biblio/models/album.dart'; 

// Clase principal para mostrar los datos de un álbum.
// Es un StatelessWidget porque solo muestra datos, no maneja estado.
class AlbumVista extends StatelessWidget {
  // 1. Propiedad que contendrá el álbum a mostrar. 
  // Debe ser requerida por el constructor.
  final Album album;
  
  // Constructor que requiere un objeto Album.
  const AlbumVista({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    // Definimos el esquema de color primario para referencias claras.
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Datos del Álbum'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      // El cuerpo será una lista deslizable (ListView) para asegurar que el contenido se vea en cualquier pantalla.
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: <Widget>[
          // 2. TÍTULO DEL ÁLBUM: Sección destacada.
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            decoration: BoxDecoration(
              color: colorScheme.tertiaryContainer, // Fondo claro para el título
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Título: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: colorScheme.onTertiaryContainer,
                  ),
                ),
                Expanded( // Permite que el título del álbum se expanda sin desbordarse
                  child: Text(
                    album.titulo, // <--- Usamos el dato del objeto Album
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: 20.0,
                      color: colorScheme.onTertiaryContainer,
                    ),
                    overflow: TextOverflow.ellipsis, // Si es muy largo, usa '...'
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25), // Espaciador

          // 3. CONTENEDOR DE DETALLES: Usamos una Card para agrupar los datos restantes.
          Card(
            elevation: 8, // Sombra para el efecto de tarjeta
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Detalles Principales', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const Divider(height: 15),
                  
                  // Cantante
                  _buildDetailRow(context, 'Cantante', album.cantante),

                  // Año de Lanzamiento
                  _buildDetailRow(context, 'Año de lanzamiento', album.anioLanzamiento.toString()),
                  
                  // Género
                  _buildDetailRow(context, 'Género', album.genero),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Imagen o Placeholder (Simulando una carátula)
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(color: colorScheme.shadow.withOpacity(0.2), blurRadius: 5)],
              ),
              child: Icon(Icons.album, size: 100, color: colorScheme.onPrimaryContainer),
            ),
          ),
        ],
      ),
    );
  }
  
  // Widget auxiliar para construir filas de detalle (Etiqueta: Valor)
  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}