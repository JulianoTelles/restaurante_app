import 'package:flutter/material.dart';
import 'cardapio_page.dart'; // Importação essencial para reconhecer a tela

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurante App',
      debugShowCheckedModeBanner: false, // Remove a faixa de debug
      theme: ThemeData(
        // Correção: Adicionado 'ColorScheme' antes do ponto
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      // Correção: Nome da classe com letra maiúscula
      home: const CardapioPage(),
    );
  }
}
