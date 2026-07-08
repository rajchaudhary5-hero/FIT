import 'package:flutter/material.dart';

import 'ai_workout/basic_info_screen.dart';
import 'trainer_screen.dart';
import 'fiting_streak_screen.dart';

import '../widgets/bottom_nav.dart';
import '../widgets/today_summary_card.dart';
import '../widgets/today_plan_card.dart';
import '../widgets/daily_mission_card.dart';
import '../widgets/quick_action_card.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 18),
            child: Icon(Icons.notifications_none),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                "Hi Raj 👋",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 8),

              const Text(
                "Let's get stronger today 💪",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                ),
              ),

              SizedBox(height: 30),

              const TodaySummaryCard(),

              SizedBox(height: 25),
              const PlanCard(),

              const SizedBox(height: 25),

              const DailyMissionCard(),

              const SizedBox(height: 35),

              const Text(
                "Quick Access",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),
              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    QuickActionCard(
                      icon: Icons.smart_toy,
                      title: "AI Workout",
                      subtitle: "Personalized AI workout plan",
                      color: Colors.blue,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BasicInfoScreen(),
                          ),
                        );
                      },
                    ),

                    QuickActionCard(
                      icon: Icons.person,
                      title: "Online Trainer",
                      subtitle: "Book a certified trainer",
                      color: Colors.green,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TrainerScreen(),
                          ),
                        );
                      },
                    ),

                    QuickActionCard(
                      icon: Icons.local_fire_department,
                      title: "Fiting Streak",
                      subtitle: "Keep your streak alive",
                      color: Colors.orange,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FitingStreakScreen(),
                          ),
                        );
                      },
                    ),

                  ],
                ),
              ),
              ],
          ),
        ),
      ),

      bottomNavigationBar: const BottomNav(),
    );
  }
}