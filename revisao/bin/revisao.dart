import 'dart:io';

import 'package:revisao/revisao.dart' as revisao;

abstract class Pagamento {
  double valorOriginal;

  Pagamento(this.valorOriginal);

  @override
  void mostrar();
}

class Cartao extends Pagamento {
  double valorFinal;

  Cartao(double valorOriginal, this.valorFinal) : super(valorOriginal);

  @override
  double resultado() {
    return valorFinal = valorOriginal * 1.02;
  }

  @override
  void mostrar() {
    stdout.write("Vc pagou com cartão o valor foi ${resultado()}  ");
  }
}

class Pix extends Pagamento {
  double valorFinal = 0;

  Pix(this.valorFinal, double valorOriginal) : super(valorOriginal);

  @override
  double resultado() {
    return valorFinal = valorOriginal * 0.9;
  }

  @override
  void mostrar() {
    stdout.write("Vc pagou com Pix o valor foi ${resultado()}  ");
  }
}

String validacao(double saldoConta, double valorfinal)
{
  if(saldoConta >= valorfinal)
  {
    return "Pagamento aprovado";
  }
  else
  {
    return "Pagamento Negado! Saldo insuficiente. Faltam R\$ ${valorfinal - saldoConta}.";
  }
}

void main() {
  print("Saldo em conta");
  double saldoConta = double.parse(stdin.readLineSync()!);

  print("Digite sua forma de pagamento");
  print("1-Cartão / 2-Pix");
  int formaPagamento = int.parse(stdin.readLineSync()!);
  double valorFinal = 0;
  if (formaPagamento == 1) {
    Cartao pagamentoCartao = Cartao(500, 0);
    valorFinal = pagamentoCartao.resultado();
    print(valorFinal);
  } else if (formaPagamento == 2) {
    Pix pagamentoPix = Pix(0, 500);
    valorFinal = pagamentoPix.resultado();
    print(valorFinal);
  }


  print(validacao(saldoConta, valorFinal));
}
