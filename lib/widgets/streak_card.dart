import 'package:flutter/material.dart';

class StreakCard extends StatelessWidget {
  final VoidCallback onTap;

  const StreakCard({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xFF1B1B1B),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Row(
              children: [
                Icon(Icons.local_fire_department,
                    color: Colors.orange, size: 32),
                SizedBox(width: 10),
                Text(
                  "Fiting Streak",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            Text(
              "🔥 12 Day Streak",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            Text(
              "Today's Photo",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),

            SizedBox(height: 6),

            Text(
              "❌ Not Uploaded",
              style: TextStyle(
                fontSize: 18,
                color: Colors.redAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}