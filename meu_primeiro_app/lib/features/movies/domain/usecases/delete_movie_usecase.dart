import 'package:meu_primeiro_app/features/movies/domain/repositories/movie_repository.dart';
import '../entities/movie.dart';

class DeleteMovieUsecase {
  final MovieRepository movieRepository;
  DeleteMovieUsecase({required this.movieRepository});

  Future<void> call({
    required Movie movieToDelete,
  }) async {
    await movieRepository.deleteMovie(movieToDelete);
  }
}