import 'package:flutter_test/flutter_test.dart';
import 'package:meu_primeiro_app/features/movies/domain/entities/movie.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/add_movie_usecase.dart';

void main() {
  // "group" organizes related tests together
  group('AddMovieUsecase', () {
    // "test" defines a single test case
    test('should add a movie to the list and return the updated list', () {
      // 1. Prepare

      final addMovieUsecase = AddMovieUsecase();
      final initialMovies = [
        Movie(id: 1, title: 'Movie 1', year: 2020, director: 'Director A'),
        Movie(id: 2, title: 'Movie 2', year: 2021, director: 'Director B'),
      ];
      final newMovie = Movie(
        id: 3,
        title: 'Movie 3',
        year: 2022,
        director: 'Director C',
      );

      // 2. Act

      final result = addMovieUsecase.call(
        movies: initialMovies,
        newMovie: newMovie,
      );

      // 3. Verify

      // Verify if the new list has 3 movies now
      expect(result.length, 3);
      // Verifiy if the new movie is in the list
      expect(result.contains(newMovie), isTrue);
    });
  });
}
