import 'package:flutter/material.dart';
import '../services/xp_service.dart';
import '../theme/app_theme.dart';

class ActiveWorkoutScreen extends StatefulWidget {
  final String name;
  final List<String> exercises;
  final int duration;
  final int calories;

  const ActiveWorkoutScreen({
    super.key,
    required this.name,
    required this.exercises,
    required this.duration,
    required this.calories,
  });

  @override
  State<ActiveWorkoutScreen> createState() => _ActiveWorkoutScreenState();
}

class _ActiveWorkoutScreenState extends State<ActiveWorkoutScreen> {
  int _currentIndex = 0;
  int _secondsLeft = 30;
  bool _isRest = false;
  bool _paused = false;
  bool _completed = false;

  late final List<int> _durations;

  @override
  void initState() {
    super.initState();
    _durations = List.generate(widget.exercises.length, (i) => 30 + (i % 3) * 15);
    _secondsLeft = _durations[0];
    _tick();
  }

  void _tick() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted || _paused || _completed) return;
      setState(() {
        if (_secondsLeft > 0) {
          _secondsLeft--;
          _tick();
        } else if (_isRest) {
          _isRest = false;
          _secondsLeft = _durations[_currentIndex];
          _tick();
        } else if (_currentIndex < widget.exercises.length - 1) {
          _currentIndex++;
          _isRest = true;
          _secondsLeft = 15;
          _tick();
        } else {
          _finish();
        }
      });
    });
  }

  Future<void> _finish() async {
    setState(() => _completed = true);
    await XpService().completeWorkout(widget.name, widget.duration, widget.calories);
  }

  void _skip() {
    setState(() {
      if (_currentIndex < widget.exercises.length - 1) {
        _currentIndex++;
        _isRest = false;
        _secondsLeft = _durations[_currentIndex];
      } else {
        _finish();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_completed) {
      return Scaffold(
        backgroundColor: AppTheme.bg,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: AppTheme.success, size: 80),
              const SizedBox(height: 20),
              const Text('Workout Complete!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('${widget.name}  •  ${widget.duration} min', style: const TextStyle(color: AppTheme.textSecondary)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.accent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '+50 XP',
                  style: TextStyle(color: AppTheme.accent, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Done', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      );
    }

    final total = widget.exercises.length;
    final progress = (_currentIndex + (_isRest ? 0 : 1)) / total;
    final current = widget.exercises[_currentIndex];
    final next = _currentIndex < total - 1 ? widget.exercises[_currentIndex + 1] : 'Finish';

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.padding),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context, false),
                  ),
                  Text(
                    '${_currentIndex + 1} / $total',
                    style: const TextStyle(color: AppTheme.textSecondary, fontWeight: FontWeight.w600),
                  ),
                  IconButton(
                    icon: Icon(_paused ? Icons.play_arrow : Icons.pause, color: Colors.white),
                    onPressed: () => setState(() {
                      _paused = !_paused;
                      if (!_paused) _tick();
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: AppTheme.surface,
                  valueColor: const AlwaysStoppedAnimation(AppTheme.accent),
                ),
              ),
              const SizedBox(height: 40),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: CircularProgressIndicator(
                      value: _secondsLeft / (_isRest ? 15 : _durations[_currentIndex]),
                      strokeWidth: 8,
                      backgroundColor: AppTheme.surface,
                      valueColor: AlwaysStoppedAnimation(_isRest ? AppTheme.warning : AppTheme.accent),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        '$_secondsLeft',
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: _isRest ? AppTheme.warning : Colors.white,
                        ),
                      ),
                      Text(
                        _isRest ? 'REST' : 'SECONDS',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: _isRest ? AppTheme.warning : AppTheme.textMuted,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Text(
                _isRest ? 'Up Next' : current,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: _isRest ? AppTheme.textMuted : Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              if (_isRest)
                Text(
                  next,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _skip,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.surface,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Skip', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_isRest) {
                          setState(() {
                            _isRest = false;
                            _secondsLeft = _durations[_currentIndex];
                          });
                        } else if (_currentIndex < total - 1) {
                          setState(() {
                            _currentIndex++;
                            _isRest = true;
                            _secondsLeft = 15;
                          });
                        } else {
                          _finish();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        _isRest ? 'Start Now' : (_currentIndex < total - 1 ? 'Done' : 'Finish'),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}