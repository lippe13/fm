import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:meu_primeiro_app/features/movies/domain/entities/movie.dart';
import 'package:meu_primeiro_app/features/movies/domain/repositories/movie_repository.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/add_movie_usecase.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/delete_movie_usecase.dart';
import 'movie_list_state.dart';

class MovieCubit extends Cubit<MovieState> {
  // Create instances of the use cases
  final AddMovieUsecase addMovieUsecase;
  final DeleteMovieUsecase deleteMovieUsecase;
  final MovieRepository movieRepository;

  MovieCubit({
    required this.addMovieUsecase,
    required this.deleteMovieUsecase,
    required this.movieRepository,
  }) : super(MovieState());

  Future<void> onInit() async {
    try {
      print("--- PASSO 4: Método 'onInit' no Cubit foi chamado."); // Debug console tests
      emit(state.copyWith(status: MovieStatus.loading));

      final movies = await movieRepository.getMovies();
      print(
        "--- PASSO 5: Lista de filmes recebida do repositório. Itens: ${movies.length}", // Debug console tests
      );

      emit(
        state.copyWith(
          movies: movies,
          status: MovieStatus.loaded,
          errorMessage: null,
        ),
      );
      print("--- PASSO 6: Novo estado emitido. A tela deve atualizar agora."); // Debug console tests
    } catch (e) {
      print('Erro ao carregar filmes: $e'); // Debug console tests
      emit(
        state.copyWith(status: MovieStatus.error, errorMessage: e.toString()),
      );
    }
  }

  // Function to add a new movie
  Future<void> addMovie(String title, int year, String director) async {
    final int id = DateTime.now().millisecondsSinceEpoch;

    try {
      print("--- PASSO 2: Método 'addMovie' no Cubit foi chamado."); // Debug console tests
      final newMovie = Movie(
        id: id,
        title: title,
        year: year,
        director: director,
      );

      // Add to the repository
      await addMovieUsecase.call(newMovie: newMovie);
      print(
        "--- PASSO 3: Filme salvo no repositório. Chamando onInit para recarregar...", // Debug console tests
      );

      // Refresh the movie list after adding
      await onInit();
      print("--- PASSO 4: Lista atualizada com sucesso!"); // Debug console tests
    } catch (e) {
      print('Erro ao adicionar filme: $e');
      // Emit error state if needed
      // emit(state.copyWith(error: e.toString()));
    }
  }

  // Function to remove a movie
  Future<void> removeMovie(Movie movie) async {
    try {
      // 1. Delega a tarefa de remover para o repositório
      await deleteMovieUsecase.call(movieToDelete: movie);
      // 2. Recarrega a lista para atualizar a UI.
      await onInit();
    } catch (e) {
      print('Erro ao remover filme: $e'); // Debug console tests
    }
  }
}