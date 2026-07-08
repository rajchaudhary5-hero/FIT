import 'package:flutter/material.dart';
import 'rescue_workout_screen.dart';

class RescueGoalScreen extends StatelessWidget {
  final String place;
  final String time;

  const RescueGoalScreen({
    super.key,
    required this.place,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("AI Rescue"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "What's your goal?",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),
            _goalButton(
              context,
              "🔥 Fat Loss",
              "Fat Loss",
            ),

            _goalButton(
              context,
              "💪 Muscle Gain",
              "Muscle Gain",
            ),

            _goalButton(
              context,
              "🏋 Strength",
              "Strength",
            ),
          ],
        ),
      ),
    );
  }

  Widget _goalButton(
    BuildContext context,
    String text,
    String goal,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: () {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RescueWorkoutScreen(
                  place: place,
                  time: time,
                  goal: goal,
                ),
              ),
            );

          },

          child: Text(
            text,
            style: const TextStyle(
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}