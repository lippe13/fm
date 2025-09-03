import 'package:flutter/material.dart';
import 'package:meu_primeiro_app/movie_cubit.dart';
import 'package:meu_primeiro_app/movie_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TelaRemover extends StatelessWidget {
  const TelaRemover({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Remover Filme'), backgroundColor: Colors.red),
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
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
                          'Ano: ${filme.ano}\nDiretor: ${filme.diretor}',
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            // Não se usa mais setState. Cubit remove.
                            context.read<MovieCubit>().removeMovie(filme);
                            ;
                          },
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
