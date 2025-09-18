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
    final snapshot = await firestore.collection('movies').get();
    return snapshot.docs.map((doc) => MovieModel.fromJson(doc.data())).toList();
  }

  @override
  Future<void> addMovie(MovieModel movie) async {
    // Uses a title as document ID for simplicity
    await firestore.collection('movies').doc(movie.title).set(movie.toJson());
  }

  @override
  Future<void> deleteMovie(MovieModel movie) async {
    await firestore.collection('movies').doc(movie.title).delete();
  }
}