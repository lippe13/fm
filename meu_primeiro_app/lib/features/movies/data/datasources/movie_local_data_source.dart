import '../models/movie_model.dart';

abstract class MovieLocalDataSource {
  Future<List<MovieModel>> getMovies();
  Future<void> cacheMovies(List<MovieModel> movies);
  // Você pode adicionar add/delete local também se a tarefa exigir
}