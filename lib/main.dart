import 'package:flutter/material.dart';
import 'mis_paginas_tab/tabbar_menu.dart';

void main() => runApp(const MiAppBeauty());

class MiAppBeauty extends StatelessWidget {
  const MiAppBeauty({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Divine Beauty',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        primaryColor: const Color(0xFFE91E63),
      ),
      // Rutas nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const TabBarMenu(),
      },
    );
  }
}