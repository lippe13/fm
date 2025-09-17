import '../entities/movie.dart';

class AddMovieUsecase {
  // "call" allows the instance of this class to be called like a function
  List<Movie> call({required List<Movie> movies, required Movie newMovie}) {
    return List.from(movies)..add(newMovie);
  }
}
