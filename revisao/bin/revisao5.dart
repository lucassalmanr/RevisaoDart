import 'dart:io';

abstract class Usuario {
  String login;

  Usuario(this.login);

  @override
  acessar() {}
}

class Gratuito extends Usuario {
  Gratuito(String login) : super(login);

  @override
  acessar() {
    print("Acesso limitado. Assine o Premium para ver mais");
  }
}

class Premium extends Usuario {
  DateTime dataExpiracao;

  Premium(String login, this.dataExpiracao) : super(login);

  @override
  acessar() {
    if (dataExpiracao.isAfter(DateTime.now())) {
      print(
          "Acesso liberado! Bem-vindo $login Sua assinatura expira em: $dataExpiracao");
    } else {
      print("Erro: Sua assinatura expirou em $dataExpiracao Renove seu plano");
    }
  }
}

void validarAcesso(Usuario u) {
  u.acessar();
}

void main() {
  print("Digite seu login");
  String login = stdin.readLineSync()!;

  print("Digite o tipo de conta");
  print("1-Gratuito / 2-Premium");

  int tipoConta = int.parse(stdin.readLineSync()!);
  if (tipoConta == 1) {
    Usuario user = Gratuito(login);
    validarAcesso(user);
  } else if (tipoConta == 2) {
    print("Digite a data de validade no formato AAAA-MM-DD");
    String data = stdin.readLineSync()!;
    Usuario user = Premium(login, DateTime.parse(data));
    validarAcesso(user);
  }
}
