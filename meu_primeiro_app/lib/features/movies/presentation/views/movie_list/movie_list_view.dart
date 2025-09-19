import 'package:flutter/material.dart';
import 'package:meu_primeiro_app/features/movies/presentation/views/movie_detail/movie_detail_view.dart';
import 'package:meu_primeiro_app/features/movies/presentation/views/movie_list/movie_list_state.dart';
import 'movie_list_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListMoviesView extends StatelessWidget {
  const ListMoviesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          print(
            "--- DEBUG VIEW: BlocBuilder chamado. Status: ${state.status}, Filmes: ${state.movies.length}", // Debug console tests
          );

          return Column(
            children: [
              SizedBox(height: 10),
              // Test button to manually trigger onInit
              ElevatedButton(
                onPressed: () {
                  print("--- DEBUG: Botão de teste pressionado"); // Debug console tests
                  context.read<MovieCubit>().onInit();
                },
                child: Text("Recarregar Filmes"),
              ),
              SizedBox(height: 10),
              Expanded(child: _buildBody(context, state)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, MovieState state) {
    switch (state.status) {
      case MovieStatus.initial:
        return Center(child: Text("Inicializando..."));
      case MovieStatus.loading:
        return Center(child: CircularProgressIndicator());
      case MovieStatus.loaded:
        return _buildMovieList(state.movies);
      case MovieStatus.error:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Erro: ${state.errorMessage}"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => context.read<MovieCubit>().onInit(),
                child: Text("Tentar Novamente"),
              ),
            ],
          ),
        );
    }
  }

  Widget _buildMovieList(List<dynamic> movies) {
    return ListView.builder(
      itemCount: movies.length + 1,
      itemBuilder: (context, index) {
        if (index < movies.length) {
          final movie = movies[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: ListTile(
              title: Text(movie.title),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  context.read<MovieCubit>().removeMovie(movie);
                },
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailView(movie: movie),
                ),
              ),
            ),
          );
        } else {
          return Center(
            child: FloatingActionButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) {
                    final TextEditingController titleController =
                        TextEditingController();
                    final TextEditingController yearController =
                        TextEditingController();
                    final TextEditingController directorController =
                        TextEditingController();

                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: SizedBox(
                          height: 300,
                          child: Column(
                            children: [
                              TextField(
                                controller: titleController,
                                decoration: InputDecoration(labelText: 'Name'),
                              ),
                              TextField(
                                controller: yearController,
                                decoration: InputDecoration(labelText: 'Year'),
                                keyboardType: TextInputType.number,
                              ),
                              TextField(
                                controller: directorController,
                                decoration: InputDecoration(
                                  labelText: 'Diretor',
                                ),
                              ),
                              SizedBox(height: 20),
                              ElevatedButton(
                                onPressed: () {
                                  print(
                                    "--- PASSO 1: Botão 'Add Movie' pressionado na Tela.",
                                  );
                                  final title = titleController.text;
                                  final yearText = yearController.text;
                                  final director = directorController.text;
                                  final year = int.tryParse(yearText);

                                  if (title.isNotEmpty &&
                                      year != null &&
                                      director.isNotEmpty) {
                                    context.read<MovieCubit>().addMovie(
                                      title,
                                      year,
                                      director,
                                    );
                                    Navigator.pop(context);
                                  } else {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: Text('Error'),
                                        content: Text(
                                          'Every field must be filled correctly!',
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: Text('OK'),
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                                },
                                child: Text('Add Movie'),
                              ),
                              SizedBox(height: 10),
                              ElevatedButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text('Cancel'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
              child: Icon(Icons.add),
            ),
          );
        }
      },
    );
  }
}
