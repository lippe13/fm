import '../../domain/entities/movie.dart';


class MovieModel extends Movie {
  const MovieModel({
    required super.id,
    required super.title,
    required super.year,
    required super.director,
  });

  // creates a MovieModel from a JSON map (from Firestore)
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'],
      year: json['year'],
      director: json['director'],
    );
  }

  // converts a MovieModel to a JSON map (to Firestore)
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'year': year,
      'director': director,
    };
  }

}