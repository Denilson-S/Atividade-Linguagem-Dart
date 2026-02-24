import 'questao-01.dart';

void main() {

  double imposto = 0.275;

  double valorTotalEstoque = preco * quantidade;
  double precoFinal = preco + (preco * imposto);

  print("Valor Total em Estoque: R\$ ${valorTotalEstoque.toStringAsFixed(2)}");
  print("Preço Final com Imposto: R\$ ${precoFinal.toStringAsFixed(2)}");

  bool verificacao = (quantidade > 0 && preco < 100);
  print("Estoque disponível e barato? $verificacao");
}