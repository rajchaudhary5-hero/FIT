import 'package:flutter/material.dart';

class ProgressTimelineScreen extends StatelessWidget {
  const ProgressTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("Progress Timeline"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          TimelineTile(
            day: "Today",
            title: "Upper Body Workout",
            xp: "+100 XP",
            done: true,
          ),

          TimelineTile(
            day: "Yesterday",
            title: "10,000 Steps",
            xp: "+50 XP",
            done: true,
          ),

          TimelineTile(
            day: "2 Days Ago",
            title: "AI Rescue Workout",
            xp: "+120 XP",
            done: true,
          ),

          TimelineTile(
            day: "3 Days Ago",
            title: "Workout Missed",
            xp: "0 XP",
            done: false,
          ),
        ],
      ),
    );
  }
}
class TimelineTile extends StatelessWidget {
  final String day;
  final String title;
  final String xp;
  final bool done;

  const TimelineTile({
    super.key,
    required this.day,
    required this.title,
    required this.xp,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1B1B1B),
      margin: const EdgeInsets.only(bottom: 18),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              done ? Colors.green : Colors.red,
          child: Icon(
            done ? Icons.check : Icons.close,
            color: Colors.white,
          ),
        ),
        title: Text(title),
        subtitle: Text(day),
        trailing: Text(
          xp,
          style: TextStyle(
            color:
                done ? Colors.orange : Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}