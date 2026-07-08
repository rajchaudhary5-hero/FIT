import 'package:flutter/material.dart';
import 'rescue_goal_screen.dart';

class RescueTimeScreen extends StatelessWidget {
  final String place;

  const RescueTimeScreen({
    super.key,
    required this.place,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("AI Rescue"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "How much time do you have?",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),
            _timeButton(
              context,
              "⏱ 5 Minutes",
              "5 Minutes",
            ),

            _timeButton(
              context,
              "⏱ 10 Minutes",
              "10 Minutes",
            ),

            _timeButton(
              context,
              "⏱ 15 Minutes",
              "15 Minutes",
            ),

            _timeButton(
              context,
              "⏱ 20 Minutes",
              "20 Minutes",
            ),
          ],
        ),
      ),
    );
  }

  Widget _timeButton(
    BuildContext context,
    String title,
    String time,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RescueGoalScreen(
                  place: place,
                  time: time,
                ),
              ),
            );
          },
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}