import 'package:flutter/material.dart';
import 'app/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'di/injection.dart' as di;

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  // Inicialize the Firebase app
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // Inicialize the local dependency injection
  await di.init();
  runApp(const MyApp());
}