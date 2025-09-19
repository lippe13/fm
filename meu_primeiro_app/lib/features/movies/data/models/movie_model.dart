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
    print("--- DEBUG MODEL: Convertendo JSON: $json"); // Debug console tests
    try {
      // Generates a unique ID if not present in JSON
      final id = json['id'] ?? DateTime.now().millisecondsSinceEpoch;

      final movie = MovieModel(
        id: id is int
            ? id
            : int.tryParse(id.toString()) ??
                  DateTime.now().millisecondsSinceEpoch,
        title: json['title'] ?? '',
        year: json['year'] ?? 0,
        director: json['director'] ?? '',
      );
      print("--- DEBUG MODEL: Filme convertido com sucesso: ${movie.title}"); // Debug console tests
      return movie;
    } catch (e) {
      print("--- DEBUG MODEL: Erro ao converter JSON: $e"); // Debug console tests
      rethrow;
    }
  }

  // converts a MovieModel to a JSON map (to Firestore)
  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'year': year, 'director': director};
  }
}
