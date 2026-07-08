import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const FitingApp());
}

class FitingApp extends StatelessWidget {
  const FitingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fiting',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}