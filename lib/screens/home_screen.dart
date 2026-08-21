import 'dart:io';
import 'package:flutter/material.dart';
import '../services/xp_service.dart';
import '../theme/app_theme.dart';
import '../widgets/today_workout_card.dart';
import '../widgets/daily_checklist.dart';
import '../widgets/weekly_progress.dart';
import '../widgets/quick_stat.dart';
import 'active_workout_screen.dart';
import 'settings_screen.dart';

class HomeScreen
    extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  final _xpService = XpService();
  String _username = 'Raj';
  String? _avatarPath;
  int? _avatarIconIndex;
  int _totalXp = 0;
  int _streak = 0;
  int _minutes = 0;
  int _steps = 0;

  final _defaultIcons = const [
    {
      'icon': Icons.person,
      'color': Colors.blue,
    },
    {
      'icon': Icons.fitness_center,
      'color': Colors.redAccent,
    },
    {
      'icon': Icons.sports_martial_arts,
      'color': Colors.green,
    },
    {
      'icon': Icons.directions_run,
      'color': Colors.orange,
    },
    {
      'icon': Icons.self_improvement,
      'color': Colors.purple,
    },
    {
      'icon': Icons.sports_gymnastics,
      'color': Colors.teal,
    },
  ];

  final _todayWorkout = const {
    'name': 'Upper Body Strength',
    'duration': 45,
    'calories': 320,
    'exercises': [
      'Push-ups',
      'Dumbbell Press',
      'Lateral Raises',
      'Tricep Dips',
      'Pull-ups',
      'Face Pulls',
      'Bicep Curls',
    ],
  };

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    await _xpService.init();
    await _xpService.checkDayReset();
    setState(() {
      _username = _xpService.username;
      _avatarPath =
          _xpService.avatarPath;
      _avatarIconIndex =
          _xpService.avatarIconIndex;
      _totalXp = _xpService.totalXp;
      _streak =
          _xpService.currentStreak;
      _minutes =
          _xpService.minutesToday;
      _steps = _xpService.stepsToday;
    });
  }

  Widget _buildAvatar(double radius) {
    if (_avatarPath != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor:
            AppTheme.surfaceLight,
        backgroundImage: FileImage(
          File(_avatarPath!),
        ),
        onBackgroundImageError:
            (_, __) {},
      );
    }
    final idx = _avatarIconIndex ?? 0;
    final icon =
        _defaultIcons[idx]['icon']
            as IconData;
    final color =
        _defaultIcons[idx]['color']
            as Color;
    return CircleAvatar(
      radius: radius,
      backgroundColor: color
          .withOpacity(0.2),
      child: Icon(
        icon,
        color: color,
        size: radius * 0.6,
      ),
    );
  }

  void _openSettings() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const SettingsScreen(),
      ),
    );
    _loadAll();
  }

  void _startTodayWorkout() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ActiveWorkoutScreen(
          name:
              _todayWorkout['name']
                  as String,
          exercises:
              _todayWorkout['exercises']
                  as List<String>,
          duration:
              _todayWorkout['duration']
                  as int,
          calories:
              _todayWorkout['calories']
                  as int,
        ),
      ),
    );
    if (result == true) _loadAll();
  }

  void _showMealMateCard() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape:
          const RoundedRectangleBorder(
            borderRadius:
                BorderRadius.vertical(
                  top: Radius.circular(
                    20,
                  ),
                ),
          ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(
          AppTheme.padding,
        ),
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme
                      .textMuted,
                  borderRadius:
                      BorderRadius.circular(
                        2,
                      ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.all(
                        10,
                      ),
                  decoration: BoxDecoration(
                    color: AppTheme
                        .warning
                        .withOpacity(
                          0.15,
                        ),
                    borderRadius:
                        BorderRadius.circular(
                          12,
                        ),
                  ),
                  child: const Icon(
                    Icons.restaurant,
                    color: AppTheme
                        .warning,
                  ),
                ),
                const SizedBox(
                  width: 16,
                ),
                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        'Fetched from Meal-Mate',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Text(
                        'Your calorie data is synced from the Meal-Mate app.',
                        style: TextStyle(
                          color: AppTheme
                              .textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showWellDonePopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor:
            AppTheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(24),
        ),
        child: Padding(
          padding: const EdgeInsets.all(
            28,
          ),
          child: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              Container(
                padding:
                    const EdgeInsets.all(
                      16,
                    ),
                decoration:
                    BoxDecoration(
                      color: AppTheme
                          .success
                          .withOpacity(
                            0.15,
                          ),
                      shape: BoxShape
                          .circle,
                    ),
                child: const Icon(
                  Icons
                      .emoji_events_rounded,
                  color:
                      AppTheme.success,
                  size: 48,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const Text(
                'Well Done! 🎉',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                'You crushed all your daily goals.',
                textAlign:
                    TextAlign.center,
                style: TextStyle(
                  color: AppTheme
                      .textSecondary,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                decoration: BoxDecoration(
                  color: AppTheme
                      .warning
                      .withOpacity(
                        0.15,
                      ),
                  borderRadius:
                      BorderRadius.circular(
                        20,
                      ),
                ),
                child: const Row(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    Icon(
                      Icons
                          .local_fire_department_rounded,
                      color: AppTheme
                          .warning,
                      size: 18,
                    ),
                    SizedBox(width: 6),
                    Text(
                      '+100 XP Bonus',
                      style: TextStyle(
                        color: AppTheme
                            .warning,
                        fontWeight:
                            FontWeight
                                .bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                    );
                    _loadAll();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppTheme.accent,
                    foregroundColor:
                        Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                    ),
                  ),
                  child: const Text(
                    'Awesome!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(
            AppTheme.padding,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap:
                        _openSettings,
                    child: _buildAvatar(
                      28,
                    ),
                  ),
                  const SizedBox(
                    width: 14,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        Text(
                          'Hi $_username 👋',
                          style: const TextStyle(
                            fontSize:
                                28,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        const Text(
                          'Ready to move?',
                          style: TextStyle(
                            color: AppTheme
                                .textSecondary,
                            fontSize:
                                16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  const Icon(
                    Icons
                        .local_fire_department_rounded,
                    color: AppTheme
                        .warning,
                    size: 14,
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  Text(
                    '$_streak day streak',
                    style: const TextStyle(
                      color: AppTheme
                          .textSecondary,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  const Icon(
                    Icons.star_rounded,
                    color:
                        AppTheme.accent,
                    size: 14,
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  Text(
                    '$_totalXp XP',
                    style: const TextStyle(
                      color: AppTheme
                          .textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 24,
              ),
              TodayWorkoutCard(
                title:
                    _todayWorkout['name']
                        as String,
                subtitle:
                    'Focus on chest, shoulders & triceps',
                duration:
                    '${_todayWorkout['duration']} min',
                calories:
                    '${_todayWorkout['calories']} kcal',
                onStart:
                    _startTodayWorkout,
              ),
              const SizedBox(
                height: 24,
              ),
              Row(
                children: [
                  QuickStat(
                    icon: Icons
                        .directions_walk_rounded,
                    value:
                        '${(_steps / 1000).toStringAsFixed(1)}k',
                    label: 'Steps',
                    color: Colors.blue,
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  QuickStat(
                    icon: Icons
                        .local_fire_department_rounded,
                    value: '526',
                    label: 'Kcal',
                    color: AppTheme
                        .warning,
                    onTap:
                        _showMealMateCard,
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  QuickStat(
                    icon: Icons
                        .timer_rounded,
                    value: '$_minutes',
                    label: 'Minutes',
                    color: AppTheme
                        .success,
                  ),
                ],
              ),
              const SizedBox(
                height: 24,
              ),
              DailyChecklist(
                onAllCompleted:
                    _showWellDonePopup,
              ),
              const SizedBox(
                height: 24,
              ),
              const WeeklyProgress(),
              const SizedBox(
                height: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
