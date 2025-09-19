import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie_model.dart';

abstract class MovieLocalDataSource {
  Future<List<MovieModel>> getMovies();
  Future<void> addMovie(MovieModel movie);
}

const CACHED_MOVIES = 'CACHED_MOVIES';

class MovieLocalDataSourceImpl implements MovieLocalDataSource {
  final SharedPreferences sharedPreferences;

  MovieLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<MovieModel>> getMovies() {
    final jsonString = sharedPreferences.getString(CACHED_MOVIES);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      final movies = jsonList.map((json) => MovieModel.fromJson(json)).toList();
      return Future.value(movies);
    } else {
      return Future.value([]);
    }
  }

  @override
  Future<void> addMovie(MovieModel movie) async {
    final lastMovies =await getMovies();
    final List<Map<String, dynamic>> jsonList = lastMovies.map((movie) => movie.toJson()).toList();
    jsonList.add(movie.toJson());
    await sharedPreferences.setString(CACHED_MOVIES, jsonEncode(jsonList));
  }
}
