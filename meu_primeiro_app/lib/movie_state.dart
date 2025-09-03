import 'Filme.dart';
import 'package:equatable/equatable.dart';

class MovieState extends Equatable {
  // Sempre terá uma lista de filmes.
  final List<Filme> movies;

  // A lista pode ser vazia.
  const MovieState({this.movies = const []});

  @override
  List<Object> get props => [movies];
}
