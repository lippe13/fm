// lib/features/movies/domain/repositories/movie_repository.dart
import '../entities/movie.dart';

// Este é o "Livro de Receitas/Ordens" do Chef. É um contrato.
// Ele diz O QUE PODE ser feito, mas não COMO.
abstract class MovieRepository {
  Future<List<Movie>> getMovies();
  Future<void> addMovie(Movie movie);
  Future<void> deleteMovie(int id); // O ID é uma String, vamos ajustar
}