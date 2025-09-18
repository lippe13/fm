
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
      // 1. Tries to get the list from the remote data source (Firestore)
      final remoteMovies = await remoteDataSource.getMovies();
      // 2. IF SUCCESSFUL, saves the list locally and returns it
      await localDataSource.cacheMovies(remoteMovies);
      return remoteMovies;
    } catch (e) {
      // 3. If there's an error (e.g., no internet), gets the last cached list
      return await localDataSource.getLastMovies();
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
