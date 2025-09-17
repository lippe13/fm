// lib/features/movies/data/repositories/movie_repository_impl.dart
import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_local_data_source.dart';
import '../datasources/movie_remote_data_source.dart';
import '../models/movie_model.dart';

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
      final remoteMovies = await remoteDataSource.getMovies();
      // Salva no cache local para uso futuro
      await localDataSource.cacheMovies(remoteMovies);
      return remoteMovies;
    } catch (e) {
      // Se o acesso remoto falhar, busca do cache local
      return await localDataSource.getMovies();
    }
  }

  @override
  Future<void> addMovie(Movie movie) {
    // A conversão de Entity para Model acontece aqui
    final movieModel = MovieModel(id: movie.id, title: movie.title, year: movie.year, director: movie.director);
    return remoteDataSource.addMovie(movieModel);
  }

  @override
  Future<void> deleteMovie(int id) {
    return remoteDataSource.deleteMovie(id);
  }
}