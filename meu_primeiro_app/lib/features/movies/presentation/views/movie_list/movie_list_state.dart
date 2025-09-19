import 'package:equatable/equatable.dart';
import 'package:meu_primeiro_app/features/movies/domain/entities/movie.dart';

enum MovieStatus { initial, loading, loaded, error }

class MovieState extends Equatable {
  final List<Movie> movies;
  final MovieStatus status;
  final String? errorMessage;

  const MovieState({
    this.movies = const [],
    this.status = MovieStatus.initial,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [movies, status, errorMessage];

  MovieState copyWith({
    List<Movie>? movies,
    MovieStatus? status,
    String? errorMessage,
  }) {
    return MovieState(
      movies: movies ?? this.movies,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
