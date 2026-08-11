import 'package:flutter/material.dart';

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

  //opeador de atibuição composta
  int contador = 0;
  contador += 2;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Olá Flutter')),
        body: const Center(
          child: Text("Hello World", style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
