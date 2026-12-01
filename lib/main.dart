
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';
import 'home_page.dart';

late SharedPreferences prefs;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  prefs = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final connecte = prefs.getBool('connecte') ?? false;

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorSchemeSeed: Colors.lightGreen,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.lightGreen,
        ),
      ),

      home: connecte ? const HomePage() : const LoginPage(),
    );
  }
}

/*
Q1: Navigator.push() ouvre une nouvelle page en conservant
la page précédente. On peut donc revenir en arrière.

Q2: Navigator.pop(context) ferme la page actuelle
et revient à la page précédente.

Q3: La page Animé possède une flèche de retour pour revenir
à la page précédente, tandis que l'accueil est la page principale.
*/
