import 'package:meu_primeiro_app/features/movies/domain/repositories/movie_repository.dart';

import '../entities/movie.dart';

class AddMovieUsecase {
  final MovieRepository movieRepository;
  AddMovieUsecase({required this.movieRepository});

  // "call" allows the instance of this class to be called like a function
  List<Movie> call({required List<Movie> movies, required Movie newMovie}) {
    return List.from(movies)..add(newMovie);
  }
}
