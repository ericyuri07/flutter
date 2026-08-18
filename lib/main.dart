import 'package:flutter/material.dart';
import 'package:uniguairaca/components/saudacao.dart';
import 'package:uniguairaca/models/administrador.dart';
import 'package:uniguairaca/models/usuario-comum.dart';
import 'package:uniguairaca/models/usuario.dart';

void main() {
  String nome = 'Luis';
  int idade = 22;
  double altura = 1.75;
  bool ativo = true;

  var cidade = 'Guarapuava'; //tipo inferido, pode reatribuir
  final data = '04 de julho'; // Valor definido em execução, imutavel
  const limiteMaximo = 100; //valor fixo em tempo de compilação

  //Nullable e operador de coalescencia nula

  int? nota;
  int notaFinal = nota =
      0; //se notaFinal for nota e nota não ter sido declarada, nota então é 0

  // operadores aritméticos
  int a = 10;
  int b = 20;
  print('soma: ${a + b}');

  int c = 15, d = 25, e = 20;

  //operador relacional e lógico
  bool podeVotar = idade >= 16 && idade <= 120;

  // operador de atribuição composta
  int contador = 0;
  contador += 2;
  contador *= 4;

  List<Usuario> usuarios = [
    Administrador(
      nome: 'Eric',
      cargo: 'CGR',
      senha: '12345678',
      email: 'Eric@gmail',
    ),
    UsuarioComum(
      nome: 'Lucas',
      email: 'joao@gmail',
      senha: '12356789',
      vale: '500',
    ),
  ];

  for (var usuario in usuarios) {
    usuario.exibirInfo();
  }
  runApp(const MyApp());
}

void estruturaControle() {
  //for tradicional
  for (var i = 1; i <= 10; i++) {
    print(i);
  }

  //for em lista
  var times = ['Palmeiras', 'Flamengo', 'Corinthias'];
  for (var time in times) {
    print('Time: $time');
  }

  // while e do while
  int tentativas = 0;
  while (tentativas < 3) {
    print('Tentativas $tentativas');
    tentativas++;
  }

  int senha = 0;
  do {
    senha++;
  } while (senha < 1);
}

void lista() {
  List<String> frutas = ['maça', 'cebola', 'uva', 'pessego'];

  for (var fruta in frutas) {
    print(fruta);
  }
}

void mapExemplo() {
  Map<String, int> notas = {'Ana': 8, 'Bruno': 6};

  notas.forEach((aluno, nota) {
    print('$aluno: $nota');
  });
}

void setExemplo() {
  Set<int> idsUnicos = {1, 2, 3};

  print('Ids Unicos $idsUnicos');
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  static const IconData alarm = IconData(0xe072, fontFamily: 'MaterialIcons');
  static const IconData cll = IconData(0xe78c, fontFamily: 'MaterialIcons');

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blueAccent,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Saudacao(nome: "Eric"),
              Saudacao(nome: "Mateus"),
              Text(
                'Titulo da Aula',
                style: TextStyle(color: Colors.greenAccent),
              ),
              Icon(MyApp.alarm, color: Colors.white, size: 24.0),
              Icon(MyApp.cll, color: Colors.amberAccent, size: 24.0),
              Icon(
                Icons.favorite,
                color: Colors.pink,
                size: 24.0,
                semanticLabel: 'Text to announce in accessibility modes',
              ),
              Image.asset(
                '../assets/images/logo.jpg',
                height: 180,
                width: 180,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
