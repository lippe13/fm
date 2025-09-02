import 'package:flutter/material.dart';
import 'main.dart'; // Para usar a classe Filme

class TelaRemover extends StatefulWidget {
  final List<Filme> filmes;

  const TelaRemover({super.key, required this.filmes});

  @override
  State<TelaRemover> createState() => _TelaRemoverState();
}

class _TelaRemoverState extends State<TelaRemover> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Remover Filme'),
        backgroundColor: Colors.red,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.filmes.length,
              itemBuilder: (context, index) {
                final filme = widget.filmes[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text(filme.titulo),
                    subtitle: Text('Ano: ${filme.ano}\nDiretor: ${filme.diretor}'),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          widget.filmes.removeAt(index);
                        });
                      },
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