import 'dart:io';

abstract class Dispositivo {
  String nome;

  Dispositivo(this.nome);

  @override
  void ligar() {}
}

class Lampada extends Dispositivo {
  int intesidade;

  Lampada(String nome, this.intesidade) : super(nome);

  @override
  void ligar() {
    print("Lampada ligada");
  }
}

class ArCondicionado extends Dispositivo {
  int temperatura;

  ArCondicionado(String nome, this.temperatura) : super(nome);

  @override
  void ligar() {
    print("Ar ligado");
  }
}

void main() {
  print("Escolha o Dispositivo para configurar");
  print("1-Lâmpada / 2-Ar");
  int dispositivo = int.parse(stdin.readLineSync()!);
  int intensidade = 0;
  int temperatura = 0;
  if (dispositivo == 1) {
    print("Digite a intensidade de 0 a 100");
    intensidade = int.parse(stdin.readLineSync()!);
    if (intensidade < 0 || intensidade > 100) {
      print("Valor invalido");
    } else {
      Lampada l1 = Lampada("Lampada da sala", intensidade);
      l1.ligar();
    }
  } else if (dispositivo == 2) {
    print("Digite a temperatura");
    temperatura = int.parse(stdin.readLineSync()!);
    if (temperatura < 16 || temperatura > 30) {
      print("Temperatura fora do limite de segurança");
    } else {
      ArCondicionado ar1 = ArCondicionado("Ar da sala", temperatura);
      ar1.ligar();
    }
  }
}
