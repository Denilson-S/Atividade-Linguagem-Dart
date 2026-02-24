
class ControleRemoto {
  int _volume = 0;

  int get volume => _volume;

  void aumentar() {
    if (_volume < 100) {
      _volume++;
      print("Volume aumentado para: $_volume\n");
    }
  }

  void diminuir() {
    if (_volume > 0) {
      _volume--;
      print("Volume diminuído para: $_volume\n");
    }
  }
}

void main() {
  var controle = ControleRemoto();
  
  controle.aumentar();
  controle.aumentar();
  print("Volume atual: ${controle.volume}");
  
  controle.diminuir();
  print("Volume final: ${controle.volume}");
}