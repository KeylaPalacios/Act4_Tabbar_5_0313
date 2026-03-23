import 'package:flutter/material.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Center asegura que la columna esté en el medio de la pantalla
    return Center( 
      child: Column(
        // Centra los elementos verticalmente dentro de la columna
        mainAxisAlignment: MainAxisAlignment.center, 
        children: [
          const Text(
            "Bienvenida a Divine Beauty",
            style: TextStyle(
              fontSize: 24, // Texto grande como en tu imagen
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center, // Por si el texto es muy largo
          ),
          const SizedBox(height: 30), // Espacio entre texto e imagen
          
          // Imagen desde GitHub (REEMPLAZA ESTA URL CON LA TUYA)
          // He añadido un borde redondeado suave como en la imagen
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              'https://raw.githubusercontent.com/KeylaPalacios/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/bas.jpg',
              height: 300, // Ajusta el tamaño según necesites
              width: 300,
              fit: BoxFit.cover,
              // Muestra un indicador de carga mientras baja la imagen
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const CircularProgressIndicator(color: Color(0xFFE91E63));
              },
              // Si la URL falla, muestra un icono de error
              errorBuilder: (context, error, stackTrace) => 
                const Icon(Icons.broken_image, size: 100, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}