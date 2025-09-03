import 'package:flutter_bloc/flutter_bloc.dart';
import 'movie_state.dart';
import 'Filme.dart';

class MovieCubit extends Cubit<MovieState> {
  // O estado inicial já começa com os filmes inicais
  MovieCubit() : super(MovieState(movies: [
    Filme(titulo: 'The Conjuring 4', ano: 2025, diretor: 'James Wan'),
    Filme(titulo: 'Avengers: End Game', ano: 2019, diretor: 'Russo Brothers'),
    Filme(titulo: 'Interstellar', ano: 2014, diretor: 'Christopher Nolan'),
  ]));

  // Função para adicionar um filme
  void addMovie(Filme novoFilme) {
    // Cria uma NOVA lista baseada na lista atual
    final updatedList = List<Filme>.from(state.movies)..add(novoFilme);
    
    // Emite um NOVO estado com a lista atualizada
    emit(MovieState(movies: updatedList));
  }

  // Função para remover um filme
  void removeMovie(Filme filmeParaRemover) {
    final updatedList = List<Filme>.from(state.movies)..remove(filmeParaRemover);

    emit(MovieState(movies: updatedList));
  }
}