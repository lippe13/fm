import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../main_screen/movie_cubit.dart';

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

  // Button Function to add a movie
  void onAddButtonPressed() {
    final titulo = titleController.text;
    final ano = int.tryParse(yearController.text);
    final diretor = directorController.text;

    // Validation
    if (titulo.isEmpty || ano == null || diretor.isEmpty) {
      return;
    }

    // Call Cubit to add the movie
    context.read<MovieCubit>().addMovie(titulo, ano, diretor);

    // Close the screen
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Movie'), backgroundColor: Colors.green),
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
            ElevatedButton(onPressed: onAddButtonPressed, child: Text('Add Movie')),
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
