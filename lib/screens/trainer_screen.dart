import 'package:flutter/material.dart';
import 'trainer_detail_screen.dart';

class TrainerScreen extends StatelessWidget {
  const TrainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trainers = [
      {
        "name": "Rahul Sharma",
        "speciality": "Strength Coach",
        "experience": "6 Years",
        "rating": "4.9",
        "icon": Icons.fitness_center,
      },
      {
        "name": "Priya Verma",
        "speciality": "Fat Loss Expert",
        "experience": "5 Years",
        "rating": "4.8",
        "icon": Icons.local_fire_department,
      },
      {
        "name": "Varun Singh",
        "speciality": "Muscle Gain",
        "experience": "7 Years",
        "rating": "5.0",
        "icon": Icons.sports_gymnastics,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Online Trainers",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: trainers.length,
        itemBuilder: (context, index) {
          final trainer = trainers[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TrainerDetailScreen(),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 18),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1B1B1B),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.blue,
                    child: Icon(
                      trainer["icon"] as IconData,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          trainer["name"] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          trainer["speciality"] as String,
                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Experience: ${trainer["experience"]}",
                          style: const TextStyle(
                            color: Colors.white54,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              trainer["rating"] as String,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TrainerDetailScreen(),
                        ),
                      );
                    },
                    child: const Text("Book"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}