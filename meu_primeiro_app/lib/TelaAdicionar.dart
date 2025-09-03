import 'package:flutter/material.dart';
import 'Filme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'movie_cubit.dart';

class TelaAdicionar extends StatefulWidget {
  const TelaAdicionar({super.key});

  @override
  State<TelaAdicionar> createState() => _TelaAdicionarState();
}

class _TelaAdicionarState extends State<TelaAdicionar> {
  // Controladores para os campos de texto
  final TextEditingController tituloController = TextEditingController();
  final TextEditingController anoController = TextEditingController();
  final TextEditingController diretorController = TextEditingController();

  // Função para validar e criar o filme
  void adicionarFilme() {
    final titulo = tituloController.text;
    final ano = int.tryParse(anoController.text);
    final diretor = diretorController.text;

    if (titulo.isEmpty || ano == null || diretor.isEmpty) {
      // Mostra um alerta se algum campo estiver inválido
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

    // Cria o filme e retorna para a tela anterior
    final novoFilme = Filme(titulo: titulo, ano: ano, diretor: diretor);
    //Cubit adiciona o filme
    context.read<MovieCubit>().addMovie(novoFilme);
    Navigator.pop(context, novoFilme);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Adicionar Filme'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: tituloController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: anoController,
              decoration: InputDecoration(labelText: 'Year'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: diretorController,
              decoration: InputDecoration(labelText: 'Diretor'),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: adicionarFilme, child: Text('Add Movie')),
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
