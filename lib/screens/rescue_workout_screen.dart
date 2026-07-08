import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RescueWorkoutScreen extends StatefulWidget {
  final String place;
  final String time;
  final String goal;

  const RescueWorkoutScreen({
    Key? key,
    required this.place,
    required this.time,
    required this.goal,
  }) : super(key: key);

  @override
  State<RescueWorkoutScreen> createState() =>
      _RescueWorkoutScreenState();
}

class _RescueWorkoutScreenState
    extends State<RescueWorkoutScreen> {

  int completed = 0;
  late List<bool> exerciseDone;

  @override
  void initState() {
    super.initState();
    exerciseDone =
        List.generate(getWorkout().length, (_) => false);
  }

  Future<void> addXP() async {
    final prefs = await SharedPreferences.getInstance();

    int xp = prefs.getInt("xp") ?? 0;

    xp += 100;

    await prefs.setInt("xp", xp);
  }

  Future<void> rescueStreak() async {
    final prefs = await SharedPreferences.getInstance();

    int streak =
        prefs.getInt("currentStreak") ?? 0;

    streak++;

    await prefs.setInt(
      "currentStreak",
      streak,
    );
  }

  List<String> getWorkout() {
    final workouts =
        <String, Map<String, List<String>>>{
          "🏠 Home": {
        "5 Minutes": [
          "20 Squats",
          "15 Push Ups",
        ],
        "10 Minutes": [
          "20 Squats",
          "15 Push Ups",
          "30 Jumping Jacks",
          "45 sec Plank",
        ],
        "20 Minutes": [
          "30 Squats",
          "25 Push Ups",
          "20 Lunges",
          "20 Burpees",
          "60 sec Plank",
        ],
      },

      "🏢 Office": {
        "5 Minutes": [
          "20 Chair Squats",
          "Desk Stretch",
        ],
        "10 Minutes": [
          "20 Chair Squats",
          "15 Desk Push Ups",
          "30 sec Wall Sit",
          "2 min Walk",
        ],
        "20 Minutes": [
          "30 Chair Squats",
          "20 Desk Push Ups",
          "Shoulder Stretch",
          "3 min Walk",
          "Wall Sit 60 sec",
        ],
      },

      "🏋 Gym": {
        "5 Minutes": [
          "Warm-up",
          "Stretch",
        ],
        "10 Minutes": [
          "Bench Press ×12",
          "Lat Pulldown ×12",
          "Shoulder Press ×12",
        ],
        "20 Minutes": [
          "Bench Press",
          "Cable Row",
          "Leg Press",
          "Shoulder Press",
          "Plank",
        ],
      },

      "🚗 Travelling": {
        "5 Minutes": [
          "20 High Knees",
          "Stretch",
        ],
        "10 Minutes": [
          "20 Squats",
          "15 Push Ups",
          "30 High Knees",
          "45 sec Plank",
        ],
        "20 Minutes": [
          "Jump Squats",
          "Mountain Climbers",
          "Burpees",
          "Plank",
          "Lunges",
        ],
      },

      "🌳 Park": {
        "5 Minutes": [
          "Jog 300m",
          "Stretch",
        ],
        "10 Minutes": [
          "Jog 500m",
          "20 Push Ups",
          "20 Lunges",
        ],
        "20 Minutes": [
          "1 km Run",
          "30 Push Ups",
          "30 Lunges",
          "20 Burpees",
        ],
      },
    };

    return workouts[widget.place]?[widget.time] ??
        ["Walk for 10 Minutes"];
  }
  @override
  Widget build(BuildContext context) {

    double progress =
        completed / getWorkout().length;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("AI Rescue Workout"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Text(
              "📍 ${widget.place}",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "⏱ ${widget.time}",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "🎯 ${widget.goal}",
              style: const TextStyle(
                color: Colors.orange,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.blueGrey.withOpacity(.18),
                borderRadius:
                    BorderRadius.circular(18),
              ),

              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  const CircleAvatar(
                    child: Icon(Icons.smart_toy),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      "Hi! I created this workout based on your location, available time and goal. Complete every exercise to rescue today's streak.",
                      style: const TextStyle(
                        fontSize: 15,
                      ),
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "AI Recommended Workout",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: getWorkout().length,

                itemBuilder: (context, index) {

                  return Card(

                    color: const Color(0xFF1B1B1B),

                    margin: const EdgeInsets.only(
                      bottom: 12,
                    ),

                    child: CheckboxListTile(

                      value: exerciseDone[index],

                      activeColor: Colors.green,

                      title: Text(
                        getWorkout()[index],
                      ),

                      secondary: CircleAvatar(
                        child: Text(
                          "${index + 1}",
                        ),
                      ),

                      onChanged: (value) {

                        setState(() {

                          exerciseDone[index] =
                              value ?? false;

                          completed =
                              exerciseDone
                                  .where((e) => e)
                                  .length;

                        });

                      },

                    ),
                  );

                },
              ),
            ),

            const SizedBox(height: 15),

            LinearProgressIndicator(
              value: progress,
              minHeight: 10,
            ),

            const SizedBox(height: 10),

            Text(
              "$completed / ${getWorkout().length} Exercises Completed",
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

                onPressed: completed == getWorkout().length
                    ? () async {

                        await addXP();
                        await rescueStreak();

                        if (!mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "🔥 Streak Rescued Successfully! +100 XP",
                            ),
                          ),
                        );

                        Navigator.pop(context, true);
                      }
                    : null,

                icon: const Icon(Icons.check_circle),

                label: const Text(
                  "Complete Workout",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}