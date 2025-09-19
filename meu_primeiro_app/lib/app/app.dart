// THIS IS THE MAIN SCREEN OF THE APPLICATION!!
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meu_primeiro_app/di/injection.dart';
import 'package:meu_primeiro_app/features/movies/domain/repositories/movie_repository.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/add_movie_usecase.dart';
import 'package:meu_primeiro_app/features/movies/domain/usecases/delete_movie_usecase.dart';
import 'package:meu_primeiro_app/features/movies/presentation/views/movie_list/movie_list_cubit.dart';
import 'package:meu_primeiro_app/features/movies/presentation/views/movie_list/movie_list_view.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MovieCubit(
      addMovieUsecase: sl.get<AddMovieUsecase>(), // Asks GetIt for an instance of AddMovieUsecase
      deleteMovieUsecase: sl.get<DeleteMovieUsecase>(), // Asks GetIt for an instance of DeleteMovieUsecase
      movieRepository: sl.get<MovieRepository>(), // Asks GetIt for an instance of MovieRepository
    )..onInit(), // PROVIDE THE CUBIT TO THE WIDGET TREE
      child: MaterialApp(
        title: 'Felipe Davila Mendes - Movie Center',
        home: MyFirstScreen(),
      ),
    );
  }
}

class MyFirstScreen extends StatefulWidget {
  const MyFirstScreen({super.key});

  @override
  State<MyFirstScreen> createState() => _MyFirstScreenState();
}

class _MyFirstScreenState extends State<MyFirstScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Felipe Davila Mendes - Movie Center'),

        actions: [],
        backgroundColor: Colors.green, // Bar Color
      ),

      body: ListMoviesView(), // BODY OF THE APP
    );
  }
}
