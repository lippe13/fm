import 'package:meu_primeiro_app/features/movies/data/datasources/movie_local_data_source.dart';
import 'package:meu_primeiro_app/features/movies/data/datasources/movie_remote_data_source.dart';
import 'package:meu_primeiro_app/features/movies/data/models/movie_model.dart';
import 'package:meu_primeiro_app/features/movies/domain/entities/movie.dart';
import 'package:meu_primeiro_app/features/movies/domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;
  final MovieLocalDataSource localDataSource;

  MovieRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<Movie>> getMovies() async {
    try {
      print("--- DEBUG REPOSITORY: Buscando filmes da fonte remota..."); // Debug console tests
      // Try to get from remote source first
      final remoteMovies = await remoteDataSource.getMovies();
      print(
        "--- DEBUG REPOSITORY: Filmes recebidos da fonte remota: ${remoteMovies.length}", // Debug console tests
      );

      // If sucessful, cache them locally
      await localDataSource.cacheMovies(remoteMovies);
      print("--- DEBUG REPOSITORY: Filmes salvos no cache local"); // Debug console tests

      return remoteMovies;
    } catch (e) {
      print("--- DEBUG REPOSITORY: Erro na fonte remota: $e"); // Debug console tests
      // If not successful, get from local cache
      final localMovies = await localDataSource.getLastMovies();
      print(
        "--- DEBUG REPOSITORY: Filmes do cache local: ${localMovies.length}", // Debug console tests
      );
      return localMovies;
    }
  }

  @override
  Future<void> addMovie(Movie movie) async {
    // creates a MovieModel from the Movie entity
    final movieModel = MovieModel(
      title: movie.title,
      year: movie.year,
      director: movie.director,
      id: movie.id,
    );

    // passes the translated object
    await remoteDataSource.addMovie(movieModel);
  }

  @override
  Future<void> deleteMovie(Movie movie) async {
    final movieModel = MovieModel(
      title: movie.title,
      year: movie.year,
      director: movie.director,
      id: movie.id,
    );

    await remoteDataSource.deleteMovie(movieModel);
  }
}
