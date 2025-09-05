import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final String title;
  final int year;
  final String director;

  const Movie({required this.title, required this.year, required this.director});

  @override
  // Equatable uses this to compare values and not memory references.
  List<Object?> get props => [title, year, director];
}
