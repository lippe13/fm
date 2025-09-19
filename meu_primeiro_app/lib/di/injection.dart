import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:meu_primeiro_app/features/movies/presentation/views/movie_list/movie_list_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meu_primeiro_app/features/movies/data/datasources/movie_local_data_source.dart';
import 'package:meu_primeiro_app/features/movies/data/datasources/movie_remote_data_source.dart';
import 'package:meu_primeiro_app/features/movies/data/repositories/movie_repository_impl.dart';
import 'package:meu_primeiro_app/features/movies/domain/repositories/movie_repository.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/add_movie_usecase.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/delete_movie_usecase.dart';

final sl = GetIt.instance; // sl = service locator

Future<void> init() async {
  
  // ### CUBIT ###
  // Use registerFactory so that a new instance is created each time it's requested
  sl.registerFactory(
    () => MovieCubit(
      addMovieUsecase: sl(), // Asks GetIt for an instance of AddMovieUsecase
      deleteMovieUsecase: sl(), // Asks GetIt for an instance of DeleteMovieUsecase
      movieRepository: sl(), // Asks GetIt for an instance of MovieRepository
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => AddMovieUsecase(movieRepository: sl()));
  sl.registerLazySingleton(() => DeleteMovieUsecase(movieRepository: sl()));

  // Repository
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Data Sources
  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(firestore: sl()),
  );
  sl.registerLazySingleton<MovieLocalDataSource>(
    () => MovieLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // Externals (Firebase, SharedPreferences)
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton(sharedPreferences);
  sl.registerSingleton(FirebaseFirestore.instance);
}