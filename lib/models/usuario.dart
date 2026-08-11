class Usuario {
  String _nome;
  String _email;
  String _senha;

  Usuario({required String nome, required String email, required String senha})
    : _nome = nome,
      _email = email,
      _senha = senha;

  String get nome => _nome;

  set nome(String novoNome) {
    _nome = novoNome;
  }

  String get email => _email;

  set email(String novoEmail) {
    _email = novoEmail;
  }

  String get senha => _senha;

  set senha(String novaSenha) {
    _senha = novaSenha;
  }

  String exibirPerfil() {
    return 'Usuario: $nome, email: $email Senha: $senha';
  }

  void exibirInfo() {
    print('Usuario: $nome, email: $email, Senha: $senha');
  }
}
