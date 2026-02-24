import 'questao-04.dart' show Usuario;

void main() {
  var usuario1 = Usuario.convidado();

  print("Login 1: ${usuario1.login} Senha: ${usuario1.senha}");
}