import 'package:flutter/material.dart';
import '../../models/user_fitness_data.dart';
import 'preferences_screen.dart';

class GoalScreen extends StatefulWidget {
  final UserFitnessData userData;

  const GoalScreen({
    super.key,
    required this.userData,
  });

  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  String goal = "Fat Loss";
  String workoutPlace = "Gym";

  final targetWeightController = TextEditingController();
  final targetDaysController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Your Goal"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            const Text(
              "Choose Your Goal",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            DropdownButtonFormField<String>(
              initialValue: goal,
              dropdownColor: Colors.black,
              decoration: const InputDecoration(
                labelText: "Fitness Goal",
                border: OutlineInputBorder(),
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
                DropdownMenuItem(
                  value: "General Fitness",
                  child: Text("General Fitness"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  goal = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            TextField(
              controller: targetWeightController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Target Weight (kg)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: targetDaysController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Target Days",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Workout Place",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),

            RadioListTile(
              value: "Gym",
              groupValue: workoutPlace,
              activeColor: Colors.blue,
              title: const Text(
                "Gym",
                style: TextStyle(color: Colors.white),
              ),
              onChanged: (value) {
                setState(() {
                  workoutPlace = value!;
                });
              },
            ),

            RadioListTile(
              value: "Home",
              groupValue: workoutPlace,
              activeColor: Colors.blue,
              title: const Text(
                "Home",
                style: TextStyle(color: Colors.white),
              ),
              onChanged: (value) {
                setState(() {
                  workoutPlace = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {

                  final updatedData = widget.userData.copyWith(
                    goal: goal,
                    workoutPlace: workoutPlace,
                    targetWeight: double.tryParse(
                      targetWeightController.text,
                    ),
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PreferencesScreen(
                        userData: updatedData,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Continue",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    targetWeightController.dispose();
    targetDaysController.dispose();
    super.dispose();
  }
}