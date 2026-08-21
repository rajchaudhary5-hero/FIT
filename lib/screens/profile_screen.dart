import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/xp_service.dart';
import '../theme/app_theme.dart';
import 'body_metrics_screen.dart';
import 'workout_history_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final _defaultIcons = const [
    {'icon': Icons.person, 'color': Colors.blue},
    {'icon': Icons.fitness_center, 'color': Colors.redAccent},
    {'icon': Icons.sports_martial_arts, 'color': Colors.green},
    {'icon': Icons.directions_run, 'color': Colors.orange},
    {'icon': Icons.self_improvement, 'color': Colors.purple},
    {'icon': Icons.sports_gymnastics, 'color': Colors.teal},
  ];

  Future<Map<String, dynamic>> _loadData() async {
    final xp = XpService();
    await xp.init();
    await xp.checkDayReset();
    return {
      'totalXp': xp.totalXp,
      'streak': xp.currentStreak,
      'longestStreak': xp.longestStreak,
      'username': xp.username,
      'avatarPath': xp.avatarPath,
      'avatarIconIndex': xp.avatarIconIndex,
      'workouts': xp.workoutsCompleted,
    };
  }

  Widget _buildAvatar(String? path, int? iconIndex, double radius) {
    if (path != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: AppTheme.surfaceLight,
        backgroundImage: FileImage(File(path)),
        onBackgroundImageError: (_, __) {},
      );
    }
    final idx = iconIndex ?? 0;
    final icon = _defaultIcons[idx]['icon'] as IconData;
    final color = _defaultIcons[idx]['color'] as Color;
    return CircleAvatar(
      radius: radius,
      backgroundColor: color.withOpacity(0.2),
      child: Icon(icon, color: color, size: radius * 0.6),
    );
  }

  void _logout() => SystemNavigator.pop();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Profile', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _loadData(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.accent, strokeWidth: 2),
            );
          }

          final data = snapshot.data!;
          final totalXp = data['totalXp'] as int;
          final streak = data['streak'] as int;
          final longestStreak = data['longestStreak'] as int;
          final username = data['username'] as String;
          final avatarPath = data['avatarPath'] as String?;
          final avatarIconIndex = data['avatarIconIndex'] as int?;
          final workouts = data['workouts'] as int;

          final level = (totalXp ~/ 500) + 1;
          final xpIntoLevel = totalXp % 500;
          final progress = xpIntoLevel / 500;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.padding),
            child: Column(
              children: [
                _buildAvatar(avatarPath, avatarIconIndex, 40),
                const SizedBox(height: 12),
                Text(username, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const Text('Fiting Member', style: TextStyle(color: AppTheme.textMuted, fontSize: 14)),
                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(AppTheme.borderRadius),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Level $level', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.accent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '$totalXp XP',
                              style: const TextStyle(color: AppTheme.accent, fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                          backgroundColor: AppTheme.surfaceLight,
                          valueColor: const AlwaysStoppedAnimation(AppTheme.accent),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$xpIntoLevel / 500 XP to Level ${level + 1}',
                        style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  children: [
                    _StatCard(
                      label: 'Workouts',
                      value: '$workouts',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutHistoryScreen())),
                    ),
                    const SizedBox(width: 12),
                    _StatCard(label: 'Streak', value: '${streak}d'),
                    const SizedBox(width: 12),
                    _StatCard(label: 'Best', value: '${longestStreak}d'),
                  ],
                ),
                const SizedBox(height: 24),

                _SettingTile(
                  icon: Icons.monitor_weight_outlined,
                  label: 'Body Metrics',
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BodyMetricsScreen())),
                ),
                _SettingTile(
                  icon: Icons.settings_rounded,
                  label: 'App Settings',
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
                ),
                const SizedBox(height: 8),
                _SettingTile(
                  icon: Icons.logout_rounded,
                  label: 'Log Out',
                  color: AppTheme.error,
                  onTap: _logout,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _StatCard({required this.label, required this.value, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.borderRadius),
          ),
          child: Column(
            children: [
              Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback? onTap;

  const _SettingTile({required this.icon, required this.label, this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: ListTile(
            leading: Icon(icon, color: color ?? AppTheme.textSecondary),
            title: Text(label, style: TextStyle(color: color ?? AppTheme.text)),
            trailing: const Icon(Icons.chevron_right, color: AppTheme.textMuted, size: 20),
          ),
        ),
      ),
    );
  }
}