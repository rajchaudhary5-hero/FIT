import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B1B),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(Icons.home, color: Colors.blue, size: 30),
          Icon(Icons.bar_chart, color: Colors.white70, size: 30),
          Icon(Icons.smart_toy, color: Colors.white70, size: 30),
          Icon(Icons.person, color: Colors.white70, size: 30),
        ],
      ),
    );
  }
}