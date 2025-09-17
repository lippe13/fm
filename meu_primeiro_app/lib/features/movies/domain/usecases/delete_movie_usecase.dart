import '../entities/movie.dart';

class DeleteMovieUsecase {
  List<Movie> call({
    required List<Movie> movies,
    required Movie movieToDelete,
  }) {
    return List.from(movies)..remove(movieToDelete);
  }
}
