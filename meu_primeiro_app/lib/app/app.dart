



// MeuApp = classe que herda as características de um StatelessWidget
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meu_primeiro_app/features/add_movie/add_movie_view.dart';
import 'package:meu_primeiro_app/features/list_movies/list_movies_view.dart';
import 'package:meu_primeiro_app/features/remove_movie/remove_movie_view.dart';
import '../features/main_screen/movie_cubit.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp x BlocProvider.
    // Creates the MovieCubit once and provides it to all child widgets.
    return BlocProvider(
      create: (context) => MovieCubit(),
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

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Just navigate to AddMovieView
                // No need to pass the movie list anymore!
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddMovieView()),
                );
              },
              child: Text('Add Movie'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // It doesn't pass the movie list anymore!
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ListMoviesView()),
                );
              },
              child: Text('List Movies'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // It doesn't pass the movie list anymore!
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RemoveMovieView()),
                );
              },
              child: Text('Remove Movie'),
            ),
          ],
        ),
      ),
    );
  }
}
