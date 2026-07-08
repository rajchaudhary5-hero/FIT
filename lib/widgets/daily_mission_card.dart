import 'package:flutter/material.dart';

class DailyMissionCard extends StatefulWidget {
  const DailyMissionCard({super.key});

  @override
  State<DailyMissionCard> createState() => _DailyMissionCardState();
}

class _DailyMissionCardState extends State<DailyMissionCard> {

  List<bool> completed = [
    true,
    true,
    false,
    false,
  ];

  final List<String> missions = [
    "Complete Today's Workout",
    "Walk 8,000 Steps",
    "Upload Fiting Streak",
    "Drink 3L Water",
  ];

  bool rewardClaimed = false;

  int xp = 150;

  double get progress =>
      completed.where((e) => e).length / missions.length;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B1B),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Row(
            children: [

              Icon(
                Icons.flag,
                color: Colors.orange,
                size: 28,
              ),

              SizedBox(width: 10),

              Text(
                "Daily Mission",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          ),

          const SizedBox(height: 20),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: Colors.white10,
              color: Colors.deepPurpleAccent,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "${completed.where((e) => e).length} of ${missions.length} missions completed",
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 18),
          Column(
            children: List.generate(
              missions.length,
              (index) {
                return CheckboxListTile(
                  value: completed[index],
                  activeColor: Colors.green,
                  checkColor: Colors.white,
                  controlAffinity:
                      ListTileControlAffinity.leading,

                  title: Text(
                    missions[index],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      decoration: completed[index]
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  onChanged: (value) {
                    setState(() {
                      completed[index] = value!;

                      xp = 100 +
                          completed.where((e) => e).length * 25;

                      if (!completed.every((e) => e)) {
                        rewardClaimed = false;
                      }
                    });
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              const Text(
                "Reward",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                "+$xp XP 🔥",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),

            ],
          ),

          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: completed.every((e) => e)
                  ? () {
                      if (!rewardClaimed) {
                        rewardClaimed = true;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "🎉 Congratulations! You earned $xp XP",
                            ),
                            backgroundColor: Colors.green,
                          ),
                        );

                        setState(() {});
                      }
                    }
                  : null,
              icon: const Icon(Icons.emoji_events),
              label: const Text(
                "Claim Reward",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),
          ],
      ),
    );
  }
}