// CÓDIGO CORRIGIDO
import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final int id; // Apenas declara o campo
  final String title;
  final int year;
  final String director;

  // O construtor agora exige o ID
  const Movie({required this.id, required this.title, required this.year, required this.director});

  @override
  List<Object?> get props => [id, title, year, director];
}