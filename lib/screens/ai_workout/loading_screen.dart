import 'dart:async';

import 'package:flutter/material.dart';

import '../../models/user_fitness_data.dart';
import 'result_screen.dart';

class LoadingScreen extends StatefulWidget {
  final UserFitnessData userData;

  const LoadingScreen({
    super.key,
    required this.userData,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            userData: widget.userData,
          ),
        ),
      );

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.smart_toy,
                size: 90,
                color: Colors.blue,
              ),

              const SizedBox(height: 30),

              const CircularProgressIndicator(),

              const SizedBox(height: 35),

              const Text(
                "AI is creating your personalized workout...",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                "Analyzing your age, weight, goal and workout preferences.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}