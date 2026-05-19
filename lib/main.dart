import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'splash_page.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const IFilmApp());
}

class IFilmApp extends StatelessWidget {
  const IFilmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'iFilm',

      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      home: const SplashPage(),
    );
  }
}