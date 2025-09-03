import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // <--- ADICIONE ESTA LINHA
import 'package:meu_primeiro_app/movie_cubit.dart'; // <--- ADICIONE ESTA LINHA
import 'package:meu_primeiro_app/TelaListar.dart';
import 'package:meu_primeiro_app/TelaRemover.dart';
import 'package:meu_primeiro_app/TelaAdicionar.dart';

void main() {
  runApp(MeuApp());
}

// MeuApp = classe que herda as características de um StatelessWidget
class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Envolvemos o MaterialApp com o BlocProvider.
    // Isso "cria" o seu MovieCubit uma única vez e o deixa disponível para todas as telas filhas.
    return BlocProvider(
      create: (context) => MovieCubit(),
      child: MaterialApp(
        title: 'Felipe Davila Mendes - Movie Center', // Adicionei um título também :)
        home: MinhaPrimeiraTela(),
      ),
    );
  }
}

class MinhaPrimeiraTela extends StatefulWidget {
  const MinhaPrimeiraTela({super.key});

  @override
  State<MinhaPrimeiraTela> createState() => _MinhaPrimeiraTelaState();
}

class _MinhaPrimeiraTelaState extends State<MinhaPrimeiraTela> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              onPressed: () {
                // Apenas navegar, não precisamos mais esperar o resultado
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TelaAdicionar()),
                );
              },
              child: Text('Add Movie'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Não se passa mais a lista de filmes!
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TelaListar()),
                );
              },
              child: Text('List Movies'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Não se passa mais a lista de filmes!
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TelaRemover()),
                );
              },
              child: Text('Remove Movie'),
            ),
          ],
        ),
      ),
    );
  }
}
