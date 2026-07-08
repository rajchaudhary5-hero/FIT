import 'package:flutter/material.dart';
import 'workout_result_screen.dart';

class AIWorkoutScreen extends StatefulWidget {
  const AIWorkoutScreen({super.key});

  @override
  State<AIWorkoutScreen> createState() => _AIWorkoutScreenState();
}

class _AIWorkoutScreenState extends State<AIWorkoutScreen> {
  String selectedGoal = "Fat Loss";
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("AI Workout"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Generate Your Workout",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            DropdownButtonFormField<String>(
              initialValue: selectedGoal,
              dropdownColor: const Color(0xFF1B1B1B),
              decoration: const InputDecoration(
                labelText: "Goal",
                border: UnderlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Fat Loss",
                  child: Text("Fat Loss"),
                ),
                DropdownMenuItem(
                  value: "Muscle Gain",
                  child: Text("Muscle Gain"),
                ),
                DropdownMenuItem(
                  value: "Strength",
                  child: Text("Strength"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedGoal = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        setState(() {
                          isLoading = true;
                        });

                        await Future.delayed(
                          const Duration(seconds: 2),
                        );

                        if (!mounted) return;

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => WorkoutResultScreen(
                              goal: selectedGoal,
                            ),
                          ),
                        );

                        setState(() {
                          isLoading = false;
                        });
                      },
                child: isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                    : const Text(
                        "Generate Workout",
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 