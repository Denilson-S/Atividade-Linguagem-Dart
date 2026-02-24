
class Usuario {
  String login;
  String senha;

  Usuario(this.login, this.senha);

  Usuario.convidado(): login = 'Guest', senha = '123456';
}

void main() {

  var usuario1 = Usuario("Fulano de tal", "ab123");
  var usuario2 = Usuario("Ciclano", "cd456");

  print("Login 1: ${usuario1.login} Senha: ${usuario1.senha}");
  print("Login 2: ${usuario2.login} Senha: ${usuario2.senha}");
}