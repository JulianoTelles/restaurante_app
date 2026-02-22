import 'package:flutter/material.dart';
import 'detalhes_page.dart'; // Importamos a tela de destino

class CardapioPage extends StatelessWidget {
  const CardapioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cardápio Digital - Etec Pedro Badran'),
        backgroundColor: const Color.fromARGB(255, 191, 168, 168),
      ),
      body: Column(
        children: [
          // Widget de Imagem (Web ou Mobile)
          Image.network(
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=500',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Hambúrguer Especial ETEC Pedro Badran',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Comando para navegar para a próxima tela
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DetalhesPage()),
              );
            },
            child: const Text('Ver Detalhes'),
          ),
        ],
      ),
    );
  }
}
