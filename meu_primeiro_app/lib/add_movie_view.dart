import 'package:flutter/material.dart';
import 'movie.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'movie_cubit.dart';

class AddMovieView extends StatefulWidget {
  const AddMovieView({super.key});

  @override
  State<AddMovieView> createState() => _AddMovieState();
}

class _AddMovieState extends State<AddMovieView> {
  // Controllers to capture user input
  final TextEditingController titleController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController directorController = TextEditingController();

  // Function to add a movie
  void AddMovie() {
    final title = titleController.text;
    final year = int.tryParse(yearController.text);
    final director = directorController.text;

    if (title.isEmpty || year == null || director.isEmpty) {
      // Exception if any field is empty or year is invalid
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error'),
          content: Text('You need to pass all the information!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    // Creates a new movie and returns it to the previous screen
    final newMovie = Movie(title: title, year: year, director: director);
    //Cubit add the movie
    context.read<MovieCubit>().addMovie(newMovie);
    Navigator.pop(context, newMovie);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Movie'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: yearController,
              decoration: InputDecoration(labelText: 'Year'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: directorController,
              decoration: InputDecoration(labelText: 'Diretor'),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: AddMovie, child: Text('Add Movie')),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }
}
