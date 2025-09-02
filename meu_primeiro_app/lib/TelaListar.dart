import 'package:flutter/material.dart';
import 'main.dart'; // Para usar a classe Filme

class TelaListar extends StatelessWidget {
  final List<Filme> filmes;

  const TelaListar({super.key, required this.filmes});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Film List'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: filmes.length,
              itemBuilder: (context, index) {
                final filme = filmes[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text(filme.titulo),
                    subtitle: Text(
                      'Year: ${filme.ano}\nDiretor: ${filme.diretor}',
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Main Screen'),
            ),
          ),
        ],
      ),
    );
  }
}