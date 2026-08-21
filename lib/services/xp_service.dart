import 'dart:convert';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';

class XpService {
  static const _xpKey = 'total_xp';
  static const _streakKey = 'current_streak';
  static const _longestStreakKey = 'longest_streak';
  static const _lastDateKey = 'last_active_date';
  static const _dailyTasksKey = 'daily_tasks_done';
  static const _dailyClaimedKey = 'daily_bonus_claimed';

  static const _weightKey = 'body_weight';
  static const _heightKey = 'body_height';
  static const _ageKey = 'body_age';
  static const _genderKey = 'body_gender';

  static const _usernameKey = 'username';
  static const _avatarPathKey = 'avatar_path';
  static const _avatarIconIndexKey = 'avatar_icon_index';

  static const _minutesKey = 'minutes_today';
  static const _stepsKey = 'steps_today';
  static const _weeklyKey = 'weekly_workouts';
  static const _workoutHistoryKey = 'workout_history';
  static const _seededKey = 'has_seeded';

  static final XpService _instance = XpService._internal();
  factory XpService() => _instance;
  XpService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
    final current = _prefs!.getInt(_streakKey) ?? 0;
    final longest = _prefs!.getInt(_longestStreakKey) ?? 0;
    if (longest == 0 && current > 0) {
      await _prefs!.setInt(_longestStreakKey, current);
    }
    await _seedIfNeeded();
  }

  Future<void> _seedIfNeeded() async {
    if (_prefs!.getBool(_seededKey) == true) return;

    final now = DateTime.now();
    final random = Random(42);

    // Seed XP & streak
    await _prefs!.setInt(_xpKey, 1250);
    await _prefs!.setInt(_streakKey, 5);
    await _prefs!.setInt(_longestStreakKey, 12);

    // Seed body metrics
    await _prefs!.setDouble(_weightKey, 72.5);
    await _prefs!.setDouble(_heightKey, 178);
    await _prefs!.setInt(_ageKey, 24);
    await _prefs!.setString(_genderKey, 'Male');

    // Seed today's activity
    await _prefs!.setInt(_stepsKey, 7240);
    await _prefs!.setInt(_minutesKey, 38);
    await _prefs!.setInt(_dailyTasksKey, 1); // workout done

    // Seed weekly progress (Mon-Thu done)
    final weekly = {'0': true, '1': true, '2': true, '3': true};
    await _prefs!.setString(_weeklyKey, jsonEncode(weekly));

    // Seed workout history
    final workoutNames = [
      'Upper Body Power', 'HIIT Cardio Blast', 'Leg Day Essentials',
      'Core & Stability', '5×5 Compound Lifts', 'Morning Wake-Up',
      'Jump Rope Burn', '10-Min Anywhere',
    ];
    final List<Map<String, dynamic>> entries = [];
    for (int i = 0; i < 18; i++) {
      final date = now.subtract(Duration(days: i + random.nextInt(2)));
      entries.add({
        'name': workoutNames[random.nextInt(workoutNames.length)],
        'date': date.toIso8601String(),
        'duration': (random.nextInt(5) + 2) * 10,
        'calories': random.nextInt(350) + 180,
      });
    }
    entries.sort((a, b) => DateTime.parse(b['date']).compareTo(DateTime.parse(a['date'])));
    await _prefs!.setString(_workoutHistoryKey, jsonEncode(entries));

    await _prefs!.setBool(_seededKey, true);
  }

  String _today() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  Future<void> checkDayReset() async {
    await init();
    final lastDate = _prefs!.getString(_lastDateKey) ?? '';
    final today = _today();

    if (lastDate != today) {
      await _prefs!.setString(_lastDateKey, today);
      await _prefs!.setInt(_dailyTasksKey, 0);
      await _prefs!.setBool(_dailyClaimedKey, false);
      await _prefs!.setInt(_minutesKey, 0);
      await _prefs!.setInt(_stepsKey, 0);

      if (lastDate.isNotEmpty) {
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        final yesterdayStr =
            '${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';

        if (lastDate == yesterdayStr) {
          final current = _prefs!.getInt(_streakKey) ?? 0;
          final next = current + 1;
          await _prefs!.setInt(_streakKey, next);
          final longest = _prefs!.getInt(_longestStreakKey) ?? 0;
          if (next > longest) {
            await _prefs!.setInt(_longestStreakKey, next);
          }
        } else {
          await _prefs!.setInt(_streakKey, 1);
        }
      } else {
        await _prefs!.setInt(_streakKey, 1);
        await _prefs!.setInt(_longestStreakKey, 1);
      }
    }
  }

  int get totalXp => _prefs?.getInt(_xpKey) ?? 0;
  int get currentStreak => _prefs?.getInt(_streakKey) ?? 0;
  int get longestStreak => _prefs?.getInt(_longestStreakKey) ?? 0;
  int get dailyTasksDone => _prefs?.getInt(_dailyTasksKey) ?? 0;
  bool get dailyBonusClaimed => _prefs?.getBool(_dailyClaimedKey) ?? false;

  Future<void> addXp(int amount) async {
    await init();
    final current = totalXp;
    await _prefs!.setInt(_xpKey, current + amount);
  }

  Future<void> markTaskDone() async {
    await checkDayReset();
    final current = dailyTasksDone;
    await _prefs!.setInt(_dailyTasksKey, current + 1);
    await addXp(25);
  }

  Future<void> markTaskUndone() async {
    await init();
    final current = dailyTasksDone;
    if (current > 0) {
      await _prefs!.setInt(_dailyTasksKey, current - 1);
      final xp = totalXp;
      await _prefs!.setInt(_xpKey, xp - 25);
    }
  }

  Future<void> claimDailyBonus() async {
    await checkDayReset();
    if (!dailyBonusClaimed) {
      await _prefs!.setBool(_dailyClaimedKey, true);
      await addXp(100);
    }
  }

  Future<void> resetAll() async {
    await init();
    await _prefs!.clear();
  }

  Future<void> saveBodyMetrics({
    required double weight,
    required double height,
    required int age,
    required String gender,
  }) async {
    await init();
    await _prefs!.setDouble(_weightKey, weight);
    await _prefs!.setDouble(_heightKey, height);
    await _prefs!.setInt(_ageKey, age);
    await _prefs!.setString(_genderKey, gender);
  }

  double? get weight => _prefs?.getDouble(_weightKey);
  double? get height => _prefs?.getDouble(_heightKey);
  int? get age => _prefs?.getInt(_ageKey);
  String? get gender => _prefs?.getString(_genderKey);

  double? get bmi {
    final w = weight;
    final h = height;
    if (w == null || h == null || h == 0) return null;
    return w / ((h / 100) * (h / 100));
  }

  double? get bodyFat {
    final b = bmi;
    final a = age;
    final g = gender;
    if (b == null || a == null || g == null) return null;
    if (g == 'Male') {
      return (1.20 * b) + (0.23 * a) - 16.2;
    } else {
      return (1.20 * b) + (0.23 * a) - 5.4;
    }
  }

  Future<void> saveProfile({
    String? username,
    String? avatarPath,
    int? avatarIconIndex,
  }) async {
    await init();
    if (username != null) await _prefs!.setString(_usernameKey, username);
    if (avatarPath != null) {
      await _prefs!.setString(_avatarPathKey, avatarPath);
      await _prefs!.remove(_avatarIconIndexKey);
    }
    if (avatarIconIndex != null) {
      await _prefs!.setInt(_avatarIconIndexKey, avatarIconIndex);
      await _prefs!.remove(_avatarPathKey);
    }
  }

  String get username => _prefs?.getString(_usernameKey) ?? 'Raj';
  String? get avatarPath => _prefs?.getString(_avatarPathKey);
  int? get avatarIconIndex => _prefs?.getInt(_avatarIconIndexKey);

  // ─── Activity ───

  int get minutesToday => _prefs?.getInt(_minutesKey) ?? 0;
  int get stepsToday => _prefs?.getInt(_stepsKey) ?? 0;

  Future<void> completeWorkout(String name, int duration, int calories) async {
    await checkDayReset();
    final current = minutesToday;
    await _prefs!.setInt(_minutesKey, current + duration);

    final historyJson = _prefs!.getString(_workoutHistoryKey) ?? '[]';
    final history = List<Map<String, dynamic>>.from(jsonDecode(historyJson));
    history.insert(0, {
      'name': name,
      'date': DateTime.now().toIso8601String(),
      'duration': duration,
      'calories': calories,
    });
    await _prefs!.setString(_workoutHistoryKey, jsonEncode(history));

    final dayIndex = DateTime.now().weekday - 1;
    final weeklyJson = _prefs!.getString(_weeklyKey) ?? '{}';
    final weekly = Map<String, dynamic>.from(jsonDecode(weeklyJson));
    weekly[dayIndex.toString()] = true;
    await _prefs!.setString(_weeklyKey, jsonEncode(weekly));
  }

  List<Map<String, dynamic>> getWorkoutHistory() {
    final historyJson = _prefs?.getString(_workoutHistoryKey) ?? '[]';
    return List<Map<String, dynamic>>.from(jsonDecode(historyJson));
  }

  int get workoutsCompleted => getWorkoutHistory().length;

  List<bool> getWeeklyProgress() {
    final weeklyJson = _prefs?.getString(_weeklyKey) ?? '{}';
    final weekly = Map<String, dynamic>.from(jsonDecode(weeklyJson));
    return List.generate(7, (i) => weekly[i.toString()] == true);
  }
}