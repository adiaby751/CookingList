import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'utils/recette_seeder.dart';

void main() async {
  // Initialiser les recettes au démarrage
  await RecetteSeeder.seed();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CookingList',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}
