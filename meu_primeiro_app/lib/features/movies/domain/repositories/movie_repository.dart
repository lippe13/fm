import '../entities/movie.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMovies();
  Future<void> addMovie(Movie movie);
  Future<void> deleteMovie(Movie movie); // Recieves a movie to make it easier to Firebase
}