import 'package:flutter/material.dart';
import 'package:meu_primeiro_app/features/main_screen/movie_cubit.dart';
import 'package:meu_primeiro_app/features/main_screen/movie_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RemoveMovieView extends StatelessWidget {
  const RemoveMovieView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Remove Movie'), backgroundColor: Colors.red),
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          final movies = state.movies;

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      child: ListTile(
                        title: Text(movie.title),
                        subtitle: Text(
                          'Ano: ${movie.year}\nDiretor: ${movie.director}',
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            // Don't use setState. Cubit remove.
                            context.read<MovieCubit>().removeMovie(movie);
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
