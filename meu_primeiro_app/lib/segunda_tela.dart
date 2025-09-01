import 'package:flutter/material.dart';
import 'package:meu_primeiro_app/main.dart';

class SegundaTela extends StatelessWidget {
  
  const SegundaTela({super.key, required this.filme});

  final Filme filme;  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${filme.titulo} - Details'),
        backgroundColor: Colors.red, // Cor diferente para sabermos que mudou
      ),
      body: Column(
        children: [ 
          Expanded(
            child: Center(
              child: Text(
                'Movie Details:\n\n'
                'Name: ${filme.titulo}\n'
                'Year: ${filme.ano}\n'
                'Diretor: ${filme.diretor}',
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ]
      ),
    );
  }
}