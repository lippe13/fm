import 'movie.dart';
import 'package:equatable/equatable.dart';

class MovieState extends Equatable {
  // There will always be a List.
  final List<Movie> movies;

  // The list can be empty by default
  const MovieState({this.movies = const []});

  @override
  List<Object> get props => [movies];
}
