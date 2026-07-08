import 'package:flutter/material.dart';

class PlanCard extends StatelessWidget {
  const PlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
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
                Icons.calendar_today_rounded,
                color: Color(0xFF9B5CFF),
                size: 22,
              ),

              SizedBox(width: 10),

              Text(
                "Today's Plan",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  "assets/images/workout.jpg",
                  width: 105,
                  height: 105,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "Upper Body Strength",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 14),

                    Row(
                      children: [

                        Icon(
                          Icons.timer_outlined,
                          size: 18,
                          color: Colors.grey,
                        ),

                        SizedBox(width: 4),

                        Text(
                          "45 min",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),

                        SizedBox(width: 18),

                        Icon(
                          Icons.local_fire_department,
                          size: 18,
                          color: Colors.orange,
                        ),

                        SizedBox(width: 4),

                        Text(
                          "320 kcal",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),

                      ],
                    ),

                  ],
                ),
              ),
              CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xFF9B5CFF),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.play_arrow_rounded,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}