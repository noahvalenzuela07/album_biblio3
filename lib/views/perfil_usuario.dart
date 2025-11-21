import 'package:flutter/material.dart';

class PerfilUsuario extends StatelessWidget {
  const PerfilUsuario({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos el esquema de color primario para referencias claras.
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    // 1. SCaffold: Proporciona la estructura base de la pantalla.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil de usuario'), // Título en la barra superior
        backgroundColor: colorScheme.primary, // Usamos el color primario del tema
        foregroundColor: colorScheme.onPrimary, // Color del texto y los íconos
      ),
      // 2. BODY: Contenido principal de la pantalla.
      body: Center( // Centra el contenedor principal
        child: Padding( // Añade un relleno alrededor del contenedor
          padding: const EdgeInsets.all(16.0),
          // 3. CONTENEDOR PRINCIPAL (Tarjeta de Perfil): Aplica estilos visuales.
          child: Container(
            width: 400, // Ancho fijo
            // Eliminamos el 'height' fijo para que se ajuste al contenido (mejor práctica)
            // height: 600, 
            decoration: BoxDecoration( // Define bordes y sombras
              color: colorScheme.surfaceVariant, // Usamos un color de superficie claro para el fondo
              border: Border.all(width: 2, color: colorScheme.primary), // Borde sólido con color primario
              borderRadius: BorderRadius.circular(20), // Bordes redondeados
              boxShadow: [
                BoxShadow(
                  color: colorScheme.shadow.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            // 4. COLUMNA: Organiza los elementos de perfil verticalmente.
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch, // Para que los divisores y textos tomen el ancho completo
              children: <Widget>[
                // Un pequeño espaciado superior
                const SizedBox(height: 20),
                
                // 5. IMAGEN DE PERFIL (CONTENEDOR SUPERIOR)
                Center(
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: ClipRRect( // Recorta la imagen en forma redondeada
                      borderRadius: BorderRadius.circular(100.0), // Radio para hacerlo circular
                      child: Icon(
                        Icons.person_pin, // Un ícono más apropiado para perfil
                        size: 120, // Tamaño del ícono de persona
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ),

                // 6. NOMBRE Y OCUPACIÓN
                Text(
                  "Juan Pérez", // Reemplazar con tu nombre
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  "Desarrollador en Flutter", // Reemplazar con tu título/ocupación
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                    color: colorScheme.secondary,
                  ),
                ),

                // Separador con tema.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
                  child: Divider(height: 1, thickness: 1, color: colorScheme.outline), 
                ),

                // 7. DESCRIPCIÓN DEL PERFIL
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Text(
                    "Juan es un muy buen programador en Flutter. Le apasiona usar Flutter para construir aplicaciones para Android e IOS, siempre escuchando su música favorita.", // Reemplazar con tu descripción
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),

                // Separador con tema.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
                  child: Divider(height: 1, thickness: 1, color: colorScheme.outline),
                ),
                
                // 8. CONTACTO (Parte inferior con Email y Teléfono)
                Text(
                  "Contacto:", 
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: <Widget>[
                      _buildContactRow(context, Icons.email, "micorreo@servidor.com"),
                      const SizedBox(height: 8),
                      _buildContactRow(context, Icons.phone, "+99 (999) 999-9999"),
                    ],
                  ),
                ),
                
                // Espaciador para empujar el contenido hacia arriba si hay espacio
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  // Widget auxiliar para crear la fila de contacto.
  Widget _buildContactRow(BuildContext context, IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontStyle: FontStyle.italic,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}