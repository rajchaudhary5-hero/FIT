import 'package:flutter/material.dart';

class WorkoutResultScreen extends StatelessWidget {
  final String goal;

  const WorkoutResultScreen({
    super.key,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    List<String> exercises = [];
    String time = "";
    String calories = "";

    if (goal == "Fat Loss") {
      exercises = [
        "🏃 Jump Rope - 3 × 2 min",
        "🔥 Burpees - 3 × 15",
        "🏔 Mountain Climbers - 3 × 20",
        "⚡ High Knees - 3 × 30 sec",
        "🧘 Plank - 45 sec",
      ];
      time = "30 min";
      calories = "450 kcal";
    } else if (goal == "Muscle Gain") {
      exercises = [
        "💪 Push-ups - 4 × 12",
        "🏋 Squats - 4 × 15",
        "🦵 Lunges - 3 × 12",
        "💺 Bench Dips - 3 × 10",
        "🧘 Plank - 60 sec",
      ];
      time = "45 min";
      calories = "320 kcal";
    } else {
      exercises = [
        "🏋 Deadlift - 5 × 5",
        "🏋 Bench Press - 5 × 5",
        "🏋 Squats - 5 × 5",
        "💪 Pull-ups - 4 × 8",
        "🧘 Side Plank - 45 sec",
      ];
      time = "40 min";
      calories = "380 kcal";
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Your AI Workout"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1B1B1B),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "🔥 $goal Workout",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              ...exercises.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Text(
                    "• $e",
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const Spacer(),

              Text(
                "⏱ Estimated Time: $time",
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 10),

              Text(
                "🔥 Calories: $calories",
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Start Workout"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}