import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'progress_timeline_screen.dart';
import 'rescue_time_screen.dart';


class FitingStreakScreen extends StatefulWidget {
  const FitingStreakScreen({super.key});

  @override
  State<FitingStreakScreen> createState() =>
      _FitingStreakScreenState();
}

class _FitingStreakScreenState extends State<FitingStreakScreen> {

  int currentStreak = 18;
  int longestStreak = 31;

  bool uploadedToday = false;

  String lastUploadDate = "";

  File? progressImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> loadStreak() async {

    final prefs = await SharedPreferences.getInstance();

    currentStreak =
        prefs.getInt("currentStreak") ?? 18;

    longestStreak =
        prefs.getInt("longestStreak") ?? 31;

    uploadedToday =
        prefs.getBool("uploadedToday") ?? false;

    lastUploadDate =
        prefs.getString("lastUploadDate") ?? "";

    String today =
        DateTime.now().toString().substring(0,10);

    if(lastUploadDate!=today){
      uploadedToday=false;
    }

    setState(() {});
  }

  Future<void> saveStreak() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setInt(
      "currentStreak",
      currentStreak,
    );

    await prefs.setInt(
      "longestStreak",
      longestStreak,
    );

    await prefs.setBool(
      "uploadedToday",
      uploadedToday,
    );

    await prefs.setString(
      "lastUploadDate",
      lastUploadDate,
    );
  }

  Future<void> pickImage() async {

    if(uploadedToday){

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content: Text(
            "Today's upload already completed.",
          ),

        ),

      );

      return;
    }

    final XFile? image =
        await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if(image==null) return;

    setState(() {

      progressImage=File(image.path);

      uploadedToday=true;

      lastUploadDate=
          DateTime.now().toString().substring(0,10);

      currentStreak++;

      if(currentStreak>longestStreak){
        longestStreak=currentStreak;
      }

    });

    await saveStreak();
  }

  @override
  void initState() {
    super.initState();
    loadStreak();
  }

  @override
  Widget build(BuildContext context) {

    double progress =
        (currentStreak/20).clamp(0.0,1.0);

    return Scaffold(

      backgroundColor:
      const Color(0xff0B0B0B),

      appBar: AppBar(

        backgroundColor: Colors.transparent,

        elevation:0,

        title: const Text(
          "Fiting Streak",
        ),

      ),

      body: ListView(

        padding:
        const EdgeInsets.all(20),

        children: [
            Container(
  padding: const EdgeInsets.all(22),
  decoration: BoxDecoration(
    color: const Color(0xFF1B1B1B),
    borderRadius: BorderRadius.circular(24),
  ),
  child: Column(
    children: [

      const Icon(
        Icons.local_fire_department,
        color: Colors.orange,
        size: 70,
      ),

      const SizedBox(height: 16),

      Text(
        "$currentStreak Days",
        style: const TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 5),

      const Text(
        "Current Streak",
        style: TextStyle(
          color: Colors.white70,
          fontSize: 17,
        ),
      ),

      const SizedBox(height: 22),

      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [

          Column(
            children: [

              Text(
                "$longestStreak",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text("Longest"),

            ],
          ),

          Column(
            children: [

              Icon(
                uploadedToday
                    ? Icons.check_circle
                    : Icons.schedule,
                color: uploadedToday
                    ? Colors.green
                    : Colors.orange,
                size: 30,
              ),

              const SizedBox(height: 6),

              Text(
                uploadedToday
                    ? "Done"
                    : "Pending",
              ),

            ],
          ),

        ],
      ),

      const SizedBox(height: 25),

      LinearProgressIndicator(
        value: progress,
        minHeight: 12,
        borderRadius: BorderRadius.circular(30),
        backgroundColor: Colors.white12,
        valueColor:
            const AlwaysStoppedAnimation(
          Colors.orange,
        ),
      ),

      const SizedBox(height: 12),

      Text(
        "${(progress * 100).toInt()}% to Next Reward",
        style: const TextStyle(
          color: Colors.white70,
        ),
      ),

      const SizedBox(height: 20),

      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.orange.withValues(alpha: .12),
          borderRadius:
              BorderRadius.circular(18),
        ),
        child: Row(
          children: [

            const Icon(
              Icons.workspace_premium,
              color: Colors.amber,
              size: 40,
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Next Reward",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  Text(
                    "${20-currentStreak <= 0 ? 0 : 20-currentStreak} Days Left",
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                ],
              ),
            ),

            const Text(
              "+250 XP",
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

          ],
        ),
      ),

    ],
  ),
),

const SizedBox(height: 25),
Container(
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: const Color(0xFF1B1B1B),
    borderRadius: BorderRadius.circular(24),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      const Text(
        "Today's Progress",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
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
          onPressed: uploadedToday ? null : pickImage,
          icon: const Icon(Icons.camera_alt),
          label: Text(
            uploadedToday
                ? "Today's Upload Completed"
                : "Upload Today's Photo",
          ),
        ),
      ),

      if (progressImage != null) ...[
        const SizedBox(height: 20),

        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.file(
            progressImage!,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ],

      const SizedBox(height: 25),

      const Text(
        "This Week",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 18),

      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          _DayCircle("M", true),
          _DayCircle("T", true),
          _DayCircle("W", true),
          _DayCircle("T", false),
          _DayCircle("F", false),
          _DayCircle("S", false),
          _DayCircle("S", false),

        ],
      ),
    ],
  ),
),

const SizedBox(height: 25),
Container(
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: const Color(0xFF1B1B1B),
    borderRadius: BorderRadius.circular(24),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      const Text(
        "Achievements",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 20),

      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [

          _BadgeCard(
            emoji: "🥉",
            title: "Bronze",
            days: "7 Days",
          ),

          _BadgeCard(
            emoji: "🥈",
            title: "Silver",
            days: "30 Days",
          ),

          _BadgeCard(
            emoji: "🥇",
            title: "Gold",
            days: "100 Days",
          ),
        ],
      ),

      const SizedBox(height: 30),

      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.orange.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.orange.withValues(alpha: .4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Row(
              children: [
                Icon(
                  Icons.smart_toy,
                  color: Colors.orange,
                  size: 30,
                ),
                SizedBox(width: 10),
                Text(
                  "AI Rescue My Streak",
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              "Missed today's workout? Let AI generate a quick workout and rescue your streak.",
              style: TextStyle(
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                ),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: const Color(0xFF1B1B1B),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    builder: (_) => const RescueBottomSheet(),
                  );
                },
                icon: const Icon(Icons.emergency),
                label: const Text(
                  "Rescue My Streak",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      const SizedBox(height: 25),

      SizedBox(
        width: double.infinity,
        height: 55,
        child: OutlinedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const ProgressTimelineScreen(),
              ),
            );
          },
          icon: const Icon(Icons.timeline),
          label: const Text(
            "View Progress Timeline",
            style: TextStyle(fontSize: 17),
          ),
        ),
      ),

    ],
  ),
),

const SizedBox(height: 25),
],
      ),
    );
  }
}

class _DayCircle extends StatelessWidget {
  final String day;
  final bool done;

  const _DayCircle(this.day, this.done);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor:
          done ? Colors.green : Colors.white12,
      child: Text(
        day,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String days;

  const _BadgeCard({
    required this.emoji,
    required this.title,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text(
          emoji,
          style: const TextStyle(fontSize: 34),
        ),

        const SizedBox(height: 8),

        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          days,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),

      ],
    );
  }
}

class RescueBottomSheet extends StatelessWidget {
  const RescueBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          const Text(
            "Where are you now?",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _location(context, "🏠 Home"),
          _location(context, "🏢 Office"),
          _location(context, "🏋 Gym"),
          _location(context, "🚗 Travelling"),
          _location(context, "🌳 Park"),

          const SizedBox(height: 20),

        ],
      ),
    );
  }

  Widget _location(BuildContext context, String place) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RescueTimeScreen(
                  place: place,
                ),
              ),
            );
          },
          child: Text(place),
        ),
      ),
    );
  }
}