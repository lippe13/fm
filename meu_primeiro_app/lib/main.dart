// lib/main.dart
import 'package:flutter/widgets.dart';
import 'package:meu_primeiro_app/app/app.dart';
import 'package:meu_primeiro_app/di/injection.dart' as di;

void main() {
  // Inicializa o GetIt antes de rodar o app
  di.initializeDependencies();
  runApp(const MyApp());
}