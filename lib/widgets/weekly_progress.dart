import 'package:flutter/material.dart';
import '../services/xp_service.dart';
import '../theme/app_theme.dart';

class WeeklyProgress
    extends StatefulWidget {
  const WeeklyProgress({super.key});

  @override
  State<WeeklyProgress> createState() =>
      _WeeklyProgressState();
}

class _WeeklyProgressState
    extends State<WeeklyProgress> {
  final _xpService = XpService();
  List<bool> _done = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _xpService.init();
    await _xpService.checkDayReset();
    setState(() {
      _done = _xpService
          .getWeeklyProgress();
    });
  }

  @override
  Widget build(BuildContext context) {
    final days = [
      'M',
      'T',
      'W',
      'T',
      'F',
      'S',
      'S',
    ];

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        const Text(
          'This Week',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment:
              MainAxisAlignment
                  .spaceBetween,
          children: List.generate(7, (
            index,
          ) {
            return Column(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _done[index]
                        ? AppTheme
                              .accent
                        : AppTheme
                              .surface,
                    shape:
                        BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      days[index],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            FontWeight
                                .bold,
                        color:
                            _done[index]
                            ? Colors
                                  .white
                            : AppTheme
                                  .textMuted,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 6,
                ),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: _done[index]
                        ? AppTheme
                              .success
                        : Colors
                              .transparent,
                    shape:
                        BoxShape.circle,
                  ),
                ),
              ],
            );
          }),
        ),
      ],
    );
  }
}
