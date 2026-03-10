import 'dart:io';

abstract class Veiculo {
  String placa;

  Veiculo(this.placa);

  @override
  String toString() {
    // TODO: implement toString
    return super.toString();
  }

  @override
  realizarRevisao() {}
}

class Carro extends Veiculo {
  int portas;

  Carro(this.portas, String placa) : super(placa);

  @override
  String toString() {
    // TODO: implement toString
    return super.toString();
  }

  @override
  realizarRevisao() {
    print("O numero de portas é $portas");
  }
}

class Moto extends Veiculo {
  int cilindradas;

  Moto(this.cilindradas, String placa) : super(placa);

  @override
  String toString() {
    // TODO: implement toString
    return super.toString();
  }

  @override
  realizarRevisao() {
    print("O numero de cilindradas é $cilindradas");
  }
}

void main() {
  List<Veiculo> oficina = [];
  int contador = 0;
  while (contador < 2) {
    print("Escolha entre carro e moto");
    print("1- Carro / 2 - Moto");

    int tipo = int.parse(stdin.readLineSync()!);

    print("Digite a plca do Veiculo");
    String placa = stdin.readLineSync()!;

    if (tipo == 1) {
      print("Digite a quantidade de portas do seu carro");
      int portas = int.parse(stdin.readLineSync()!);

      Carro C1 = Carro(portas, placa);
      oficina.add(C1);
    }
    if (tipo == 2) {
      print("Digite a quantidade de cilindradas da sua moto ");
      int cilindradas = int.parse(stdin.readLineSync()!);

      Moto m1 = Moto(cilindradas, placa);
      oficina.add(m1);
    }
    contador++;
  }

  print("Digite uma placa para busca");

  String placaBusca = stdin.readLineSync()!;

  for (int i = 0; i < oficina.length; i++) {
    if (placaBusca == oficina[i].placa) {
      oficina[i].realizarRevisao();
    }
  }
}
