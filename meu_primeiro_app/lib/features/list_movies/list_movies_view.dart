import 'package:flutter/material.dart';
import 'package:meu_primeiro_app/features/main_screen/movie_state.dart';
import '../main_screen/movie_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder;

class ListMoviesView extends StatelessWidget {
  const ListMoviesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Film List'), backgroundColor: Colors.blue),
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          // 'state.movies' will always have the current list of movies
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
                          'Year: ${movie.year}\nDiretor: ${movie.director}',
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