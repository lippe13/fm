import 'package:meu_primeiro_app/features/movies/domain/repositories/movie_repository.dart';

import '../entities/movie.dart';

class DeleteMovieUsecase {

  final MovieRepository movieRepository;
  DeleteMovieUsecase({required this.movieRepository});
  
  List<Movie> call({
    required List<Movie> movies,
    required Movie movieToDelete,
  }) {
    return List.from(movies)..remove(movieToDelete);
  }
}
