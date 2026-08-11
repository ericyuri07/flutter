import 'package:uniguairaca/models/usuario.dart';

class Administrador extends Usuario {
  String _cargo;

  Administrador({
    required super.nome,
    required super.email,
    required super.senha,
    required String cargo,
  }) : _cargo = cargo;

  String get cargo => _cargo;

  set cargo(String novoCargo) {
    _cargo = novoCargo;
  }

  @override
  void exibirInfo() {
    print(
      ' Nome: ${super.nome}, Email: ${super.email}, Senha: ${super.senha}, Cargo: $cargo',
    );
  }
}
