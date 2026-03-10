import 'dart:io';

abstract class Encomenda {
  String codigo;
  double peso;

  Encomenda(this.codigo, this.peso);

    @override
  void gerarEtiqueta() {}
}

class EnvioNormal extends Encomenda {
  int prazo = 10;

  EnvioNormal(String codigo, double peso, this.prazo) : super(codigo, peso);

  @override
  void gerarEtiqueta() {
    print("Encomenda $codigo confirmada! Prazo de entrega: $prazo dias");
  }
}

class EnvioSedex extends Encomenda {
  int prazo = 2;

  EnvioSedex(String codigo, double peso, this.prazo) : super(codigo, peso);

    @override
  void gerarEtiqueta() {
    print("Encomenda $codigo confirmada! Prazo de entrega: $prazo dias");
  }
}

void main() {
  print("Qual o codigo da encomenda");
  String codigo = stdin.readLineSync()!;

  print("Qual o peso da encomenda");
  double peso = double.parse(stdin.readLineSync()!);

  print("Qual o tipo do frete");
  print("1-Normal / 2-Sedex");
  int frete = int.parse(stdin.readLineSync()!);
  if (frete == 1) {
    EnvioNormal normal = EnvioNormal(codigo, peso, 10);

    if (peso > 30) {
      print("Erro: O peso máximo permitido é 30kg");
    } else {
      normal.gerarEtiqueta();
    }
  }
  if (frete == 2) {
    EnvioSedex sedex = EnvioSedex(codigo, peso, 2);
    if (peso > 30) {
      print("Erro: O peso máximo permitido é 30kg");
    } else {
      sedex.gerarEtiqueta();
    }
  }
}
