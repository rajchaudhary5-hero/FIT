import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'progress_timeline_screen.dart';
import 'ai_workout_screen.dart';
import 'profile_screen.dart';

import '../widgets/bottom_nav.dart';

/// Root widget of the app. Owns which tab is active and keeps each tab's
/// state alive (via IndexedStack) when switching between them.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const List<Widget> _tabs = [
    HomeScreen(),
    ProgressTimelineScreen(),
    AIWorkoutScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
