import 'package:flutter/material.dart';
import '../../models/user_fitness_data.dart';
import 'loading_screen.dart';

class PreferencesScreen extends StatefulWidget {
  final UserFitnessData userData;

  const PreferencesScreen({
    super.key,
    required this.userData,
  });

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  String experience = "Beginner";
  String equipment = "Full Gym";
  String medicalCondition = "None";

  final workoutDaysController = TextEditingController(text: "5");
  final workoutMinutesController = TextEditingController(text: "60");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),
      appBar: AppBar(
        title: const Text("Preferences"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            const Text(
              "Workout Preferences",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            DropdownButtonFormField<String>(
              initialValue: experience,
              dropdownColor: Colors.black,
              decoration: const InputDecoration(
                labelText: "Experience",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Beginner",
                  child: Text("Beginner"),
                ),
                DropdownMenuItem(
                  value: "Intermediate",
                  child: Text("Intermediate"),
                ),
                DropdownMenuItem(
                  value: "Advanced",
                  child: Text("Advanced"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  experience = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            TextField(
              controller: workoutDaysController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Workout Days / Week",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: workoutMinutesController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Workout Minutes / Day",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              initialValue: equipment,
              dropdownColor: Colors.black,
              decoration: const InputDecoration(
                labelText: "Equipment",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Full Gym",
                  child: Text("Full Gym"),
                ),
                DropdownMenuItem(
                  value: "Dumbbells",
                  child: Text("Dumbbells"),
                ),
                DropdownMenuItem(
                  value: "Resistance Bands",
                  child: Text("Resistance Bands"),
                ),
                DropdownMenuItem(
                  value: "Bodyweight Only",
                  child: Text("Bodyweight Only"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  equipment = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              initialValue: medicalCondition,
              dropdownColor: Colors.black,
              decoration: const InputDecoration(
                labelText: "Medical Condition",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "None",
                  child: Text("None"),
                ),
                DropdownMenuItem(
                  value: "Back Pain",
                  child: Text("Back Pain"),
                ),
                DropdownMenuItem(
                  value: "Knee Pain",
                  child: Text("Knee Pain"),
                ),
                DropdownMenuItem(
                  value: "Shoulder Pain",
                  child: Text("Shoulder Pain"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  medicalCondition = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  final updatedData = widget.userData.copyWith(
                    experience: experience,
                    workoutDays: int.tryParse(workoutDaysController.text),
                    workoutMinutes: int.tryParse(workoutMinutesController.text),
                    equipment: equipment,
                    medicalCondition: medicalCondition,
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LoadingScreen(
                        userData: updatedData,
                      ),
                    ),
                  );
                },
                child: const Text("Generate AI Plan"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    workoutDaysController.dispose();
    workoutMinutesController.dispose();
    super.dispose();
  }
}