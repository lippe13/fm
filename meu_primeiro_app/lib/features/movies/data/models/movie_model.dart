// lib/features/movies/data/models/movie_model.dart
import '../../domain/entities/movie.dart';

class MovieModel extends Movie {
  const MovieModel({
    required super.id,
    required super.title,
    required super.year,
    required super.director,
  });

  // Converte um documento do Firestore (Map) para um MovieModel
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'],
      year: json['year'],
      director: json['director'],
    );
  }

  // Converte um MovieModel para um Map que pode ser salvo no Firestore
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'year': year,
      'director': director,
    };
  }
}