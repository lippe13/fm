import 'package:flutter_test/flutter_test.dart';
import 'package:meu_primeiro_app/features/movies/domain/entities/movie.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/delete_movie_usecase.dart';

void main() {
  group('DeleteMovieUsecase', () {
    test('should remove a movie from the list and return the updated list', () {
      // 1. Arrange (Prepare)

      final deleteMovieUsecase = DeleteMovieUsecase();
      final movieToDelete = Movie(
        id: 4,
        title: 'Movie 2',
        year: 2021,
        director: 'Director B',
      );
      final initialMovies = [
        Movie(id: 5, title: 'Movie 1', year: 2020, director: 'Director A'),
        movieToDelete, // Movie to be deleted
      ];

      // 2. Act

      final result = deleteMovieUsecase.call(
        movies: initialMovies,
        movieToDelete: movieToDelete,
      );

      // 3. Verify

      // Only 1 Movie in the list
      expect(result.length, 1);
      // Verify if the movieToDelete is no longer in the list
      expect(result.contains(movieToDelete), isFalse);
      // Verify if the remaining movie is the correct one
      expect(result.first.title, 'Movie 1');
    });
  });
}
