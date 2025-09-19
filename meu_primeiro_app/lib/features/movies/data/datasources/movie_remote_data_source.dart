import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/movie_model.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getMovies();
  Future<void> addMovie(MovieModel movie);
  Future<void> deleteMovie(MovieModel movie);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final FirebaseFirestore firestore;

  MovieRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<MovieModel>> getMovies() async {
    print("--- DEBUG: Buscando filmes do Firestore..."); // Debug console tests
    final snapshot = await firestore.collection('movies').get();
    print("--- DEBUG: Documentos encontrados: ${snapshot.docs.length}"); // Debug console tests

    final movies = snapshot.docs.map((doc) {
      print("--- DEBUG: Documento ID: ${doc.id}, Dados: ${doc.data()}"); // Debug console tests
      return MovieModel.fromJson(doc.data());
    }).toList();

    print("--- DEBUG: Filmes convertidos: ${movies.length}"); // Debug console tests
    return movies;
  }

  @override
  Future<void> addMovie(MovieModel movie) async {
    // Uses the movie ID as document ID for uniqueness
    await firestore
        .collection('movies')
        .doc(movie.id.toString())
        .set(movie.toJson());
  }

  @override
  Future<void> deleteMovie(MovieModel movie) async {
    await firestore.collection('movies').doc(movie.id.toString()).delete();
  }
}
