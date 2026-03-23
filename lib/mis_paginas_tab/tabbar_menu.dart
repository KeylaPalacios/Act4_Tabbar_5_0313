import 'package:flutter/material.dart';
import 'inicio_page.dart';
import 'productos_page.dart';
import 'novedades_page.dart';
import 'carrito_page.dart';
import 'perfil_page.dart';

class TabBarMenu extends StatefulWidget {
  const TabBarMenu({super.key});

  @override
  State<TabBarMenu> createState() => _TabBarMenuState();
}

class _TabBarMenuState extends State<TabBarMenu> {
  int _index = 0;

  // Lista de las 5 pantallas importadas
  final List<Widget> _paginas = [
    const InicioPage(),
    const ProductosPage(),
    const NovedadesPage(),
    const CarritoPage(),
    const PerfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Divine Beauty", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFE91E63), // Rosa vibrante
        centerTitle: true,
        elevation: 0,
      ),
      // Mostramos la página actual
      body: _paginas[_index], 
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (n) => setState(() => _index = n),
        type: BottomNavigationBarType.fixed, // Necesario para 5 iconos
        selectedItemColor: const Color(0xFFE91E63),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.brush), label: "Productos"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Novedades"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Carrito"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Yo"),
        ],
      ),
    );
  }
}