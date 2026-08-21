import 'package:flutter/material.dart';
import '../services/xp_service.dart';
import '../theme/app_theme.dart';

class DailyChecklist extends StatefulWidget {
  final VoidCallback? onAllCompleted;

  const DailyChecklist({super.key, this.onAllCompleted});

  @override
  State<DailyChecklist> createState() => _DailyChecklistState();
}

class _DailyChecklistState extends State<DailyChecklist> {
  final _xpService = XpService();
  bool _initialized = false;

  final List<Map<String, dynamic>> items = [
    {'icon': Icons.fitness_center_rounded, 'label': 'Complete Workout', 'color': AppTheme.accent},
    {'icon': Icons.directions_walk_rounded, 'label': 'Walk 8,000 Steps', 'color': AppTheme.success},
    {'icon': Icons.water_drop_rounded, 'label': 'Drink 2.5L Water', 'color': Colors.blue},
  ];

  List<bool> done = [false, false, false];

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    await _xpService.init();
    await _xpService.checkDayReset();
    final tasksDone = _xpService.dailyTasksDone;
    final claimed = _xpService.dailyBonusClaimed;

    setState(() {
      if (claimed && tasksDone >= items.length) {
        done = List.generate(items.length, (_) => true);
      } else {
        done = List.generate(items.length, (i) => i < tasksDone);
      }
      _initialized = true;
    });
  }

  Future<void> _toggle(int index) async {
    if (!_initialized) return;

    final wasDone = done[index];
    setState(() {
      done[index] = !wasDone;
    });

    if (!wasDone) {
      await _xpService.markTaskDone();
    } else {
      await _xpService.markTaskUndone();
    }

    if (done.every((d) => d) && !_xpService.dailyBonusClaimed) {
      await _xpService.claimDailyBonus();
      widget.onAllCompleted?.call();
    }
  }

  bool get _allDone => done.every((d) => d);

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        child: const CircularProgressIndicator(color: AppTheme.accent, strokeWidth: 2),
      );
    }

    if (_allDone) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: AppTheme.surface.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(Icons.check_circle_outline, color: AppTheme.textMuted.withOpacity(0.5), size: 32),
            const SizedBox(height: 10),
            Text(
              'All goals done for today',
              style: TextStyle(
                color: AppTheme.textMuted.withOpacity(0.6),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'See you tomorrow',
              style: TextStyle(
                color: AppTheme.textMuted.withOpacity(0.4),
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Daily Goals',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...List.generate(items.length, (index) {
          final item = items[index];
          final isDone = done[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: isDone ? AppTheme.surface.withOpacity(0.6) : AppTheme.surface,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () => _toggle(index),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      Icon(item['icon'], color: item['color'], size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item['label'],
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            decoration: isDone ? TextDecoration.lineThrough : null,
                            color: isDone ? AppTheme.textMuted : AppTheme.text,
                          ),
                        ),
                      ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: isDone
                            ? Icon(Icons.check_circle_rounded, color: AppTheme.success, key: ValueKey('check$index'))
                            : Icon(Icons.circle_outlined, color: AppTheme.textMuted, key: ValueKey('uncheck$index')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        Text(
          '+25 XP per task  •  +100 XP daily bonus',
          style: TextStyle(
            color: AppTheme.textMuted,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}