import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie_model.dart';

abstract class MovieLocalDataSource {
  Future<List<MovieModel>> getLastMovies();
  Future<void> cacheMovies(List<MovieModel> movies);
}

const CACHED_MOVIES = 'CACHED_MOVIES';

class MovieLocalDataSourceImpl implements MovieLocalDataSource {
  final SharedPreferences sharedPreferences;

  MovieLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<MovieModel>> getLastMovies() {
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
  Future<void> cacheMovies(List<MovieModel> movies) {
    final List<Map<String, dynamic>> jsonList = movies
        .map((movie) => movie.toJson())
        .toList();
    return sharedPreferences.setString(CACHED_MOVIES, jsonEncode(jsonList));
  }
}
