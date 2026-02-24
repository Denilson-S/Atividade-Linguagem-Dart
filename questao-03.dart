
void exibirDetalhes(String nome, {required double preco, double desconto = 0}) {
  double precoComDesconto = preco - desconto;
  
  print("--- Detalhes Formatados ---");
  print("Produto: $nome");
  print("Preço Original: R\$ ${preco.toStringAsFixed(2)}");
  print("Desconto aplicado: R\$ ${desconto.toStringAsFixed(2)}");
  print("Preço Final: R\$ ${precoComDesconto.toStringAsFixed(2)}");
}

void main() {

  exibirDetalhes("Teclado Mecânico", preco: 250.00, desconto: 30.00);
}