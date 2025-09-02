import 'package:flutter/material.dart';
import 'package:meu_primeiro_app/TelaListar.dart';
import 'package:meu_primeiro_app/TelaRemover.dart';
import 'package:meu_primeiro_app/TelaAdicionar.dart';

void main() {
  runApp(MeuApp());
}

// MeuApp é uma classe que herda as características de um StatelessWidget
class MeuApp extends StatelessWidget {
  // O construtor é opcional aqui, mas é uma boa prática
  const MeuApp({super.key});

  // Todo StatelessWidget precisa ter um método build()
  // Ele descreve como o widget deve ser desenhado na tela
  @override
  Widget build(BuildContext context) {
    // MaterialApp é o widget raiz que nos dá funcionalidades
    // como navegação, temas, etc. É o "alicerce" do app.
    return MaterialApp(
      // A propriedade 'home' define qual será a primeira tela
      // a ser exibida.
      home: MinhaPrimeiraTela(),
    );
  }
}

class MinhaPrimeiraTela extends StatefulWidget {
  const MinhaPrimeiraTela({super.key});

  @override
  State<MinhaPrimeiraTela> createState() => _MinhaPrimeiraTelaState();
}

class Filme {
  String titulo;
  int ano;
  String diretor;

  Filme({required this.titulo, required this.ano, required this.diretor});
}

class _MinhaPrimeiraTelaState extends State<MinhaPrimeiraTela> {
  final List<Filme> filmes = [
    Filme(titulo: 'The Conjuring 4', ano: 2025, diretor: 'James Wan'),
    Filme(titulo: 'Avengers: End Game', ano: 2019, diretor: 'Russo Brothers'),
    Filme(titulo: 'Interstellar', ano: 2014, diretor: 'Christopher Nolan'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. A barra do topo do aplicativo
      appBar: AppBar(
        title: Text('Felipe Davila Mendes - Movie Center'),

        actions: [],
        backgroundColor: Colors.green, // Cor de fundo da barra
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                final novoFilme = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TelaAdicionar()),
                );
                if (novoFilme != null && novoFilme is Filme) {
                  setState(() {
                    filmes.add(novoFilme);
                  });
                }
              },
              child: Text('Add Movie'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TelaListar(filmes: filmes),
                  ),
                );
              },
              child: Text('List Movies'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TelaRemover(filmes: filmes),
                  ),
                );
              },
              child: Text('Remover Filme'),
            ),
          ],
        ),
      ),
    );
  }
}
