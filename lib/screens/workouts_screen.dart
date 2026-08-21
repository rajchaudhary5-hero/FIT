import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'active_workout_screen.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  final List<Map<String, dynamic>> _workouts = const [
    {'name': 'HIIT Cardio Blast', 'duration': 25, 'category': 'Fat Loss', 'color': 0xFFF59E0B, 'calories': 320},
    {'name': 'Jump Rope Burn', 'duration': 20, 'category': 'Fat Loss', 'color': 0xFFF59E0B, 'calories': 280},
    {'name': 'Upper Body Power', 'duration': 45, 'category': 'Muscle Gain', 'color': 0xFF6366F1, 'calories': 380},
    {'name': 'Leg Day Essentials', 'duration': 50, 'category': 'Muscle Gain', 'color': 0xFF6366F1, 'calories': 420},
    {'name': '5×5 Compound Lifts', 'duration': 40, 'category': 'Strength', 'color': 0xFFEF4444, 'calories': 350},
    {'name': 'Core & Stability', 'duration': 30, 'category': 'Strength', 'color': 0xFFEF4444, 'calories': 220},
    {'name': '10-Min Anywhere', 'duration': 10, 'category': 'Express', 'color': 0xFF22C55E, 'calories': 150},
    {'name': 'Morning Wake-Up', 'duration': 15, 'category': 'Express', 'color': 0xFF22C55E, 'calories': 120},
  ];

  final Map<String, List<String>> _exercises = const {
    'HIIT Cardio Blast': ['Jumping Jacks', 'Burpees', 'Mountain Climbers', 'High Knees', 'Squat Jumps'],
    'Jump Rope Burn': ['Basic Skip', 'Alternate Foot', 'High Knee Skip', 'Double Unders'],
    'Upper Body Power': ['Push-ups', 'Dumbbell Press', 'Lateral Raises', 'Tricep Dips', 'Pull-ups'],
    'Leg Day Essentials': ['Squats', 'Romanian Deadlifts', 'Lunges', 'Leg Press', 'Calf Raises'],
    '5×5 Compound Lifts': ['Squats 5×5', 'Bench Press 5×5', 'Barbell Rows 5×5', 'Overhead Press 5×5', 'Deadlifts 1×5'],
    'Core & Stability': ['Plank', 'Side Plank', 'Dead Bug', 'Bird Dog', 'Glute Bridge'],
    '10-Min Anywhere': ['Jump Squats', 'Push-ups', 'Plank', 'Lunges', 'Burpees'],
    'Morning Wake-Up': ['Arm Circles', 'Torso Twists', 'Cat-Cow Stretch', 'Bodyweight Squats'],
  };

  List<String> get _categories {
    final cats = <String>[];
    for (final w in _workouts) {
      if (!cats.contains(w['category'])) cats.add(w['category']);
    }
    return cats;
  }

  List<Map<String, dynamic>> _forCategory(String cat) =>
      _workouts.where((w) => w['category'] == cat).toList();

  void _openDetail(BuildContext context, Map<String, dynamic> workout) {
    final exercises = _exercises[workout['name']] ?? ['Exercise 1', 'Exercise 2'];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _WorkoutSheet(
        name: workout['name'] as String,
        duration: workout['duration'] as int,
        calories: workout['calories'] as int,
        exercises: exercises,
        onStart: () => _startWorkout(context, workout, exercises),
      ),
    );
  }

  void _startWorkout(BuildContext context, Map<String, dynamic> workout, List<String> exercises) {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ActiveWorkoutScreen(
          name: workout['name'] as String,
          exercises: exercises,
          duration: workout['duration'] as int,
          calories: workout['calories'] as int,
        ),
      ),
    );
  }

  void _openRescue(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _RescueSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = _categories;

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemCount: categories.length + 2,
          itemBuilder: (context, index) {
            if (index == 0) {
              return const Padding(
                padding: EdgeInsets.fromLTRB(AppTheme.padding, 8, AppTheme.padding, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Browse', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('All workouts', style: TextStyle(color: AppTheme.textSecondary, fontSize: 16)),
                  ],
                ),
              );
            }

            if (index == 1) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(AppTheme.padding, 0, AppTheme.padding, 24),
                child: InkWell(
                  onTap: () => _openRescue(context),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFF59E0B).withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.bolt, color: Color(0xFFF59E0B), size: 22),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('AI Rescue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                              SizedBox(height: 2),
                              Text('Quick workout based on your location', style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios, color: AppTheme.textMuted, size: 14),
                      ],
                    ),
                  ),
                ),
              );
            }

            final category = categories[index - 2];
            final items = _forCategory(category);
            if (items.isEmpty) return const SizedBox.shrink();

            final color = Color(items.first['color'] as int);

            return Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppTheme.padding),
                    child: Row(
                      children: [
                        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                        const SizedBox(width: 10),
                        Text(
                          category,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textMuted, letterSpacing: 0.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  ...items.map((w) {
                    return InkWell(
                      onTap: () => _openDetail(context, w),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: AppTheme.padding, vertical: 14),
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: Color(0xFF1E1E26), width: 1)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                w['name'] as String,
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                              ),
                            ),
                            Text(
                              '${w['duration']} min',
                              style: const TextStyle(color: AppTheme.textMuted, fontSize: 14),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_ios, color: AppTheme.textMuted, size: 12),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _WorkoutSheet extends StatelessWidget {
  final String name;
  final int duration;
  final int calories;
  final List<String> exercises;
  final VoidCallback onStart;

  const _WorkoutSheet({
    required this.name,
    required this.duration,
    required this.calories,
    required this.exercises,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.padding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppTheme.textMuted, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 24),
          Text(name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('$duration min  •  $calories kcal  •  ${exercises.length} exercises', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14)),
          const SizedBox(height: 20),
          ...exercises.asMap().entries.map((e) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(color: AppTheme.surface, shape: BoxShape.circle),
                    child: Center(
                      child: Text('${e.key + 1}', style: const TextStyle(color: AppTheme.accent, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(child: Text(e.value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))),
                ],
              ),
            );
          }).toList(),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: onStart,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accent,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Start Workout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _RescueSheet extends StatefulWidget {
  @override
  State<_RescueSheet> createState() => _RescueSheetState();
}

class _RescueSheetState extends State<_RescueSheet> {
  String? _place;
  String? _time;

  final _places = ['🏠 Home', '🏢 Office', '🏋 Gym', '🚗 Travelling', '🌳 Park'];
  final _times = ['5 min', '10 min', '15 min', '20 min'];

  final _workouts = const <String, Map<String, List<String>>>{
    '🏠 Home': {
      '5 min': ['20 Squats', '15 Push Ups'],
      '10 min': ['20 Squats', '15 Push Ups', '30 Jumping Jacks', '45 sec Plank'],
      '20 min': ['30 Squats', '25 Push Ups', '20 Lunges', '20 Burpees', '60 sec Plank'],
    },
    '🏢 Office': {
      '5 min': ['20 Chair Squats', 'Desk Stretch'],
      '10 min': ['20 Chair Squats', '15 Desk Push Ups', '30 sec Wall Sit', '2 min Walk'],
      '20 min': ['30 Chair Squats', '20 Desk Push Ups', 'Shoulder Stretch', '3 min Walk', 'Wall Sit 60 sec'],
    },
    '🏋 Gym': {
      '5 min': ['Warm-up', 'Stretch'],
      '10 min': ['Bench Press ×12', 'Lat Pulldown ×12', 'Shoulder Press ×12'],
      '20 min': ['Bench Press', 'Cable Row', 'Leg Press', 'Shoulder Press', 'Plank'],
    },
    '🚗 Travelling': {
      '5 min': ['20 High Knees', 'Stretch'],
      '10 min': ['20 Squats', '15 Push Ups', '30 High Knees', '45 sec Plank'],
      '20 min': ['Jump Squats', 'Mountain Climbers', 'Burpees', 'Plank', 'Lunges'],
    },
    '🌳 Park': {
      '5 min': ['Jog 300m', 'Stretch'],
      '10 min': ['Jog 500m', '20 Push Ups', '20 Lunges'],
      '20 min': ['1 km Run', '30 Push Ups', '30 Lunges', '20 Burpees'],
    },
  };

  List<String> get _exercises {
    if (_place == null || _time == null) return [];
    return _workouts[_place]?[_time] ?? ['Walk for 10 Minutes'];
  }

  void _startRescue(BuildContext context) {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ActiveWorkoutScreen(
          name: 'AI Rescue',
          exercises: _exercises,
          duration: int.parse(_time!.split(' ')[0]),
          calories: 120,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.padding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppTheme.textMuted, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 24),

          if (_place == null) ...[
            const Text('Where are you?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ..._places.map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => setState(() => _place = p),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.surface,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(p, style: const TextStyle(fontSize: 16)),
                ),
              ),
            )),
          ] else if (_time == null) ...[
            Row(
              children: [
                IconButton(icon: const Icon(Icons.arrow_back_ios, size: 18), onPressed: () => setState(() => _place = null)),
                const Text('How much time?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            ..._times.map((t) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => setState(() => _time = t),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.surface,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('⏱ $t', style: const TextStyle(fontSize: 16)),
                ),
              ),
            )),
          ] else ...[
            Row(
              children: [
                IconButton(icon: const Icon(Icons.arrow_back_ios, size: 18), onPressed: () => setState(() => _time = null)),
                const Expanded(child: Text('AI Rescue Workout', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
              ],
            ),
            const SizedBox(height: 4),
            Text('$_place  •  $_time', style: const TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 20),

            ..._exercises.asMap().entries.map((e) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(color: const Color(0xFFF59E0B).withOpacity(0.15), shape: BoxShape.circle),
                      child: const Center(child: Icon(Icons.bolt, color: Color(0xFFF59E0B), size: 14)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(child: Text(e.value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))),
                  ],
                ),
              );
            }).toList(),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => _startRescue(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF59E0B),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Start Rescue Workout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}