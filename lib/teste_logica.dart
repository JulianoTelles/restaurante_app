import 'dart:math';

class Produto {
  final String nome;
  double preco;
  final String categoria;
  // Adicionado para o exercício anterior:
  final List<String> ingredientes;

  Produto({
    required this.nome,
    required this.preco,
    required this.categoria,
    required this.ingredientes,
  });

  void aplicarDesconto(double percentual) {
    preco -= (preco * percentual / 100);
    print('Novo preço de $nome: R\$ ${preco.toStringAsFixed(2)}');
  }
}

void main() {
  final p1 = Produto(
    nome: 'Hambúrguer Gourmet',
    preco: 35.0,
    categoria: 'Lanches',
    ingredientes: ['Pão', 'Carne', 'Queijo'],
  );

  final p2 = Produto(
    nome: 'Suco Natural',
    preco: 12.0,
    categoria: 'Bebidas',
    ingredientes: ['Fruta', 'Gelo'],
  );

  print('--- Sistema de Gestão de Cardápio ---');
  p1.aplicarDesconto(10);

  List<Produto> cardapio = [p1, p2];

  // Loop for para imprimir os nomes
  for (var item in cardapio) {
    print('Produto: ${item.nome}');
  }
}
