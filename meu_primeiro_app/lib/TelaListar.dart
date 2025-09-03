import 'package:flutter/material.dart';
import 'package:meu_primeiro_app/movie_state.dart';
import 'movie_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder;

class TelaListar extends StatelessWidget {
  const TelaListar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Film List'), backgroundColor: Colors.blue),
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          // 'state.movies' sempre terá a lista mais atualizada
          final filmes = state.movies;

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: filmes.length,
                  itemBuilder: (context, index) {
                    final filme = filmes[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      child: ListTile(
                        title: Text(filme.titulo),
                        subtitle: Text(
                          'Year: ${filme.ano}\nDiretor: ${filme.diretor}',
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Main Screen'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}