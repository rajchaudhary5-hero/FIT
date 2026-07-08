import 'package:flutter/material.dart';
import '../../models/user_fitness_data.dart';

class ResultScreen extends StatelessWidget {
  final UserFitnessData userData;

  const ResultScreen({
    super.key,
    required this.userData,
  });

  @override
  Widget build(BuildContext context) {

    double bmi =
        userData.weight / ((userData.height / 100) * (userData.height / 100));

    int calories;

    int protein;

    double water;

    if (userData.goal == "Fat Loss") {
      calories = 2200;
      protein = 120;
      water = 3.5;
    } else if (userData.goal == "Muscle Gain") {
      calories = 2900;
      protein = 160;
      water = 4;
    } else {
      calories = 2500;
      protein = 140;
      water = 3;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Your AI Plan"),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1B1B),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Row(
                  children: [

                    Icon(
                      Icons.smart_toy,
                      color: Colors.blue,
                      size: 34,
                    ),

                    SizedBox(width: 10),

                    Text(
                      "AI Summary",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 20),

                Text(
                  "Goal : ${userData.goal}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                Text(
                  "Current Weight : ${userData.weight} kg",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                Text(
                  "Target Weight : ${userData.targetWeight ?? userData.weight} kg",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                Text(
                  "BMI : ${bmi.toStringAsFixed(1)}",
                  style: const TextStyle(fontSize: 18),
                ),

              ],
            ),
          ),

          const SizedBox(height: 25),
          Row(
            children: [

              Expanded(
                child: _infoCard(
                  "Calories",
                  "$calories kcal",
                  Icons.local_fire_department,
                  Colors.orange,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: _infoCard(
                  "Protein",
                  "$protein g",
                  Icons.restaurant,
                  Colors.green,
                ),
              ),

            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [

              Expanded(
                child: _infoCard(
                  "Water",
                  "$water L",
                  Icons.water_drop,
                  Colors.blue,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: _infoCard(
                  "Sleep",
                  "8 Hours",
                  Icons.bedtime,
                  Colors.purple,
                ),
              ),

            ],
          ),

          const SizedBox(height: 30),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1B1B),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Today's Targets",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                _targetTile(
                  Icons.check_circle,
                  "Complete Workout",
                ),

                _targetTile(
                  Icons.directions_walk,
                  "Walk 10,000 Steps",
                ),

                _targetTile(
                  Icons.restaurant,
                  "Eat $protein g Protein",
                ),

                _targetTile(
                  Icons.water_drop,
                  "Drink $water L Water",
                ),

              ],
            ),
          ),

          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1B1B),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Weekly Workout Split",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                _dayTile("Monday", "Chest + Triceps"),
                _dayTile("Tuesday", "Back + Biceps"),
                _dayTile("Wednesday", "Cardio + Core"),
                _dayTile("Thursday", "Legs"),
                _dayTile("Friday", "Shoulders"),
                _dayTile("Saturday", "Full Body"),
                _dayTile("Sunday", "Recovery & Stretching"),

              ],
            ),
          ),

          const SizedBox(height: 25),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1B1B),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Row(
                  children: [
                    Icon(
                      Icons.smart_toy,
                      color: Colors.blue,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "AI Recommendation",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Text(
                  "Based on your profile, AI recommends focusing on ${userData.goal}. "
                  "Train ${userData.workoutDays ?? 5} days per week, maintain "
                  "$protein g protein daily and drink $water L water.",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "Estimated Goal Time: ${userData.targetWeight != null ? "8-12 Weeks" : "Depends on consistency"}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

              ],
            ),
          ),

          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Workout Plan Saved Successfully!"),
                  ),
                );
              },
              icon: const Icon(Icons.save),
              label: const Text(
                "Save Plan",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              icon: const Icon(Icons.refresh),
              label: const Text(
                "Generate Again",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _infoCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B1B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _targetTile(IconData icon, String title) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.green),
      title: Text(title),
    );
  }

  Widget _dayTile(String day, String workout) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(
        backgroundColor: Colors.blue,
        child: Icon(Icons.fitness_center,
            color: Colors.white, size: 18),
      ),
      title: Text(day),
      subtitle: Text(workout),
    );
  }
}