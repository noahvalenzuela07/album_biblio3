// Código 5-42. Clase Album utilizada en el ejercicio de la vista de datos de un álbum musical.
class Album {
  // Propiedades del álbum. Se inicializan como constantes (final)
  // para que sean inmutables una vez creado el objeto.
  final String titulo;
  final String cantante;
  final int anioLanzamiento;
  final String genero;

  // Constructor que requiere todos los campos.
  // La sintaxis 'this.propiedad' es una abreviatura de Dart.
  const Album({
    required this.titulo,
    required this.cantante,
    required this.anioLanzamiento,
    required this.genero,
  });
}