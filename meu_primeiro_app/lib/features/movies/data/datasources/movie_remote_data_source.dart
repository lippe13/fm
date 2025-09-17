import '../models/movie_model.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getMovies();
  Future<void> addMovie(MovieModel movie);
  Future<void> deleteMovie(int id);
}