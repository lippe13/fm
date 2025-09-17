import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:meu_primeiro_app/features/movies/domain/entities/movie.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/add_movie_usecase.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/delete_movie_usecase.dart';
import 'movie_list_state.dart';

class MovieCubit extends Cubit<MovieState> {
  // Create instances of the use cases
  final AddMovieUsecase addMovieUsecase;
  final DeleteMovieUsecase deleteMovieUsecase;

  // Initial state with some example movies
  MovieCubit({required this.addMovieUsecase, required this.deleteMovieUsecase})
    : super(
        MovieState(
          movies: [
            Movie(
              id: 1,
              title: 'The Conjuring 4',
              year: 2025,
              director: 'James Wan',
            ),
            Movie(
              id: 2,
              title: 'Avengers: End Game',
              year: 2019,
              director: 'Russo Brothers',
            ),
            Movie(
              id: 3,
              title: 'Interstellar',
              year: 2014,
              director: 'Christopher Nolan',
            ),
          ],
        ),
      );

  // Function to add a new movie
  void addMovie(String title, int year, String director) {
    final int id = DateTime.now().millisecondsSinceEpoch; // Unique ID

    final newMovie = Movie(
      id: id,
      title: title,
      year: year,
      director: director,
    );

    // Cubbit calls the usecase to handle the logic
    final updatedList = addMovieUsecase.call(
      movies: state.movies,
      newMovie: newMovie,
    );

    emit(state.copyWith(movies: updatedList));
  }

  // Function to validate input and add movie
  bool onAddMoviePressed(String title, String yearStr, String director) {
    final year = int.tryParse(yearStr); // Using it as int
    if (title.isEmpty || year == null || director.isEmpty) {
      return false;
    }

    // If validation passes, CALL THE addMovie function that already uses the Usecase!
    addMovie(title, year, director);

    return true;
  }

  // Function to remove a movie
  void removeMovie(Movie movieToRemove) {
    // Cubbit calls the usecase to handle the logic
    final updatedList = deleteMovieUsecase.call(
      movies: state.movies,
      movieToDelete: movieToRemove,
    );

    emit(state.copyWith(movies: updatedList));
  }
}
