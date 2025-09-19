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
      final localMovies = await localDataSource.getMovies();
      return localMovies;
    } catch (e) {
      return [];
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

    try {
      // passes the translated object
      await localDataSource.addMovie(movieModel);
    } catch (e) {
      print('error when adding movie to local database: $e');
    }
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
