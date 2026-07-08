import 'package:flutter/material.dart';

class WeeklyCard extends StatelessWidget {
  const WeeklyCard({super.key});

  @override
  Widget build(BuildContext context) {
    final days = [
      ["Mon", true],
      ["Tue", true],
      ["Wed", true],
      ["Thu", true],
      ["Fri", false],
      ["Sat", false],
      ["Sun", false],
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B1B),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Weekly Progress",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days.map((day) {
              bool completed = day[1] as bool;

              return Column(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: completed
                        ? Colors.green
                        : Colors.grey.shade700,
                    child: Icon(
                      completed ? Icons.check : Icons.close,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    day[0] as String,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              );
            }).toList(),
          ),

          const SizedBox(height: 25),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.57,
              minHeight: 10,
              backgroundColor: Colors.grey.shade800,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Colors.green),
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "4 of 7 days completed",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
