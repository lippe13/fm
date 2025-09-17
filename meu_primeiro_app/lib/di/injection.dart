// lib/di/injection.dart
import 'package:get_it/get_it.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/add_movie_usecase.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/delete_movie_usecase.dart';
import 'package:meu_primeiro_app/features/movies/presentation/views/movie_list/movie_list_cubit.dart';
// ... importe todos os seus arquivos de usecases, repositórios, datasources e cubit

// Cria uma instância global do GetIt (Service Locator)
final sl = GetIt.instance;

void initializeDependencies() {
  // Datasources (você precisará criar as implementações concretas depois)
  // sl.registerLazySingleton<MovieRemoteDataSource>(() => MovieRemoteDataSourceImpl(firestore: FirebaseFirestore.instance));
  // sl.registerLazySingleton<MovieLocalDataSource>(() => MovieLocalDataSourceImpl(sharedPreferences: await SharedPreferences.getInstance()));

  // Repository
  // sl.registerLazySingleton<MovieRepository>(() => MovieRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()));
  
  // Usecases
  sl.registerLazySingleton(() => AddMovieUsecase());
  sl.registerLazySingleton(() => DeleteMovieUsecase());

  // Cubit
  sl.registerFactory(() => MovieCubit(addMovieUsecase: sl(), deleteMovieUsecase: sl()));
  // sl.registerFactory(() => MovieCubit(addMovieUsecase: sl(), deleteMovieUsecase: sl()));
}