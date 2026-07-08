import 'package:flutter/material.dart';
import 'summary_item.dart';
import 'goal_progress.dart';

class TodaySummaryCard extends StatelessWidget {
  const TodaySummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B1B),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Today's Summary",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              const Expanded(
                flex: 3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    SummaryItem(
                      icon: Icons.directions_walk,
                      value: "8,104",
                      label: "Steps",
                      color: Colors.blue,
                    ),

                    SummaryItem(
                      icon: Icons.local_fire_department,
                      value: "526",
                      label: "Kcal",
                      color: Colors.orange,
                    ),

                    SummaryItem(
                      icon: Icons.timer,
                      value: "62",
                      label: "Min",
                      color: Colors.green,
                    ),

                  ],
                ),
              ),

              const SizedBox(width: 18),

              const GoalProgress(
                progress: 0.80,
              ),
              ],
          ),
        ],
      ),
    );
  }
}