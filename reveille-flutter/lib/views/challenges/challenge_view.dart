import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sensors_plus/sensors_plus.dart';
import '../../services/alarm_service.dart';
import '../../services/stats_service.dart';
import '../../services/quip_engine.dart';
import '../../models/alarm.dart';

class ChallengeView extends StatefulWidget {
  final ChallengeType challengeType;

  const ChallengeView({super.key, required this.challengeType});

  @override
  State<ChallengeView> createState() => _ChallengeViewState();
}

class _ChallengeViewState extends State<ChallengeView> {
  String _introQuip = '';
  bool _showIntro = true;

  @override
  void initState() {
    super.initState();
    final quipEngine = context.read<QuipEngine>();
    _introQuip = quipEngine.getChallengeIntro(widget.challengeType);

    // Hide intro after delay
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _showIntro = false);
      }
    });
  }

  void _onComplete() {
    final alarmService = context.read<AlarmService>();
    final statsService = context.read<StatsService>();

    statsService.recordChallengeCompleted();
    statsService.recordWakeUp(
      snoozed: false,
      firstAlarm: alarmService.currentSnoozeCount == 0,
    );

    alarmService.completeChallenge();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),

            // Header
            Icon(
              _getChallengeIcon(),
              size: 60,
              color: Colors.orange,
            ),
            const SizedBox(height: 16),
            Text(
              widget.challengeType.displayName.toUpperCase(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            ),

            // Intro quip
            if (_showIntro) ...[
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  _introQuip,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
              ),
            ],

            const Spacer(),

            // Challenge content
            _buildChallenge(),

            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildChallenge() {
    switch (widget.challengeType) {
      case ChallengeType.math:
        return _MathChallenge(onComplete: _onComplete);
      case ChallengeType.shake:
        return _ShakeChallenge(onComplete: _onComplete);
      case ChallengeType.memory:
        return _MemoryChallenge(onComplete: _onComplete);
      case ChallengeType.walk:
        return _WalkChallenge(onComplete: _onComplete);
      case ChallengeType.none:
        return ElevatedButton(
          onPressed: _onComplete,
          child: const Text('Dismiss'),
        );
    }
  }

  IconData _getChallengeIcon() {
    switch (widget.challengeType) {
      case ChallengeType.none:
        return Icons.touch_app;
      case ChallengeType.math:
        return Icons.functions;
      case ChallengeType.shake:
        return Icons.vibration;
      case ChallengeType.memory:
        return Icons.psychology;
      case ChallengeType.walk:
        return Icons.directions_walk;
    }
  }
}

// MARK: - Math Challenge

class _MathChallenge extends StatefulWidget {
  final VoidCallback onComplete;

  const _MathChallenge({required this.onComplete});

  @override
  State<_MathChallenge> createState() => _MathChallengeState();
}

class _MathChallengeState extends State<_MathChallenge> {
  late int _a, _b, _answer;
  late String _operator;
  final _controller = TextEditingController();
  bool _isWrong = false;
  int _wrongCount = 0;

  @override
  void initState() {
    super.initState();
    _generateProblem();
  }

  void _generateProblem() {
    final random = Random();
    final ops = ['+', '-', '×'];
    _operator = ops[random.nextInt(ops.length)];

    switch (_operator) {
      case '+':
        _a = random.nextInt(41) + 10;
        _b = random.nextInt(41) + 10;
        _answer = _a + _b;
        break;
      case '-':
        _a = random.nextInt(70) + 30;
        _b = random.nextInt(_a - 10) + 10;
        _answer = _a - _b;
        break;
      case '×':
        _a = random.nextInt(11) + 2;
        _b = random.nextInt(11) + 2;
        _answer = _a * _b;
        break;
    }
  }

  void _checkAnswer() {
    final userAnswer = int.tryParse(_controller.text);
    if (userAnswer == _answer) {
      widget.onComplete();
    } else {
      setState(() {
        _isWrong = true;
        _wrongCount++;
        _controller.clear();
      });
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) setState(() => _isWrong = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Problem
        Text(
          '$_a $_operator $_b',
          style: const TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.w200,
          ),
        ),
        const SizedBox(height: 32),

        // Input
        SizedBox(
          width: 150,
          child: TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 40),
            decoration: InputDecoration(
              hintText: '?',
              filled: true,
              fillColor: _isWrong
                  ? Colors.red.withOpacity(0.3)
                  : Colors.grey[900],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),

        if (_wrongCount > 2) ...[
          const SizedBox(height: 16),
          Text(
            'Hint: between ${_answer - 10} and ${_answer + 10}',
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],

        const SizedBox(height: 24),

        ElevatedButton(
          onPressed: _checkAnswer,
          child: const Text('Submit'),
        ),
      ],
    );
  }
}

// MARK: - Shake Challenge

class _ShakeChallenge extends StatefulWidget {
  final VoidCallback onComplete;

  const _ShakeChallenge({required this.onComplete});

  @override
  State<_ShakeChallenge> createState() => _ShakeChallengeState();
}

class _ShakeChallengeState extends State<_ShakeChallenge> {
  int _shakeCount = 0;
  final int _targetShakes = 30;
  StreamSubscription? _accelerometerSubscription;
  DateTime? _lastShake;

  @override
  void initState() {
    super.initState();
    _startListening();
  }

  void _startListening() {
    _accelerometerSubscription = accelerometerEventStream().listen((event) {
      final magnitude = sqrt(
        event.x * event.x + event.y * event.y + event.z * event.z,
      );

      if (magnitude > 15) {
        final now = DateTime.now();
        if (_lastShake == null ||
            now.difference(_lastShake!).inMilliseconds > 200) {
          _lastShake = now;
          setState(() {
            _shakeCount++;
            if (_shakeCount >= _targetShakes) {
              widget.onComplete();
            }
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _accelerometerSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = _shakeCount / _targetShakes;

    return Column(
      children: [
        // Progress circle
        SizedBox(
          width: 200,
          height: 200,
          child: Stack(
            children: [
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 10,
                backgroundColor: Colors.grey[800],
                valueColor: const AlwaysStoppedAnimation(Colors.orange),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$_shakeCount',
                      style: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '/ $_targetShakes',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          'SHAKE YOUR PHONE',
          style: TextStyle(
            fontSize: 16,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),
      ],
    );
  }
}

// MARK: - Memory Challenge

class _MemoryChallenge extends StatefulWidget {
  final VoidCallback onComplete;

  const _MemoryChallenge({required this.onComplete});

  @override
  State<_MemoryChallenge> createState() => _MemoryChallengeState();
}

class _MemoryChallengeState extends State<_MemoryChallenge> {
  final List<int> _pattern = [];
  final List<int> _userPattern = [];
  bool _showingPattern = true;
  int? _currentHighlight;

  final _colors = [Colors.red, Colors.blue, Colors.green, Colors.yellow];

  @override
  void initState() {
    super.initState();
    _generatePattern();
    _playPattern();
  }

  void _generatePattern() {
    final random = Random();
    for (int i = 0; i < 4; i++) {
      _pattern.add(random.nextInt(4));
    }
  }

  Future<void> _playPattern() async {
    setState(() => _showingPattern = true);

    for (int i = 0; i < _pattern.length; i++) {
      await Future.delayed(const Duration(milliseconds: 600));
      setState(() => _currentHighlight = _pattern[i]);
      await Future.delayed(const Duration(milliseconds: 400));
      setState(() => _currentHighlight = null);
    }

    await Future.delayed(const Duration(milliseconds: 300));
    setState(() => _showingPattern = false);
  }

  void _onTileTap(int index) {
    if (_showingPattern) return;

    setState(() => _currentHighlight = index);
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _currentHighlight = null);
    });

    _userPattern.add(index);

    // Check if correct
    if (_userPattern[_userPattern.length - 1] !=
        _pattern[_userPattern.length - 1]) {
      // Wrong - reset
      _userPattern.clear();
      _playPattern();
      return;
    }

    // Check if complete
    if (_userPattern.length == _pattern.length) {
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          _showingPattern ? 'MEMORIZE' : 'REPEAT',
          style: const TextStyle(
            fontSize: 16,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: 220,
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: 4,
            itemBuilder: (context, index) {
              final isHighlighted = _currentHighlight == index;
              return GestureDetector(
                onTap: () => _onTileTap(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: _colors[index].withOpacity(isHighlighted ? 1 : 0.4),
                    borderRadius: BorderRadius.circular(16),
                    border: isHighlighted
                        ? Border.all(color: Colors.white, width: 3)
                        : null,
                  ),
                ),
              );
            },
          ),
        ),
        if (!_showingPattern) ...[
          const SizedBox(height: 24),
          Text(
            '${_userPattern.length} / ${_pattern.length}',
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ],
    );
  }
}

// MARK: - Walk Challenge

class _WalkChallenge extends StatefulWidget {
  final VoidCallback onComplete;

  const _WalkChallenge({required this.onComplete});

  @override
  State<_WalkChallenge> createState() => _WalkChallengeState();
}

class _WalkChallengeState extends State<_WalkChallenge> {
  int _steps = 0;
  final int _targetSteps = 20;
  // TODO: Implement pedometer using pedometer package

  @override
  Widget build(BuildContext context) {
    final progress = _steps / _targetSteps;

    return Column(
      children: [
        // Progress circle
        SizedBox(
          width: 200,
          height: 200,
          child: Stack(
            children: [
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 10,
                backgroundColor: Colors.grey[800],
                valueColor: const AlwaysStoppedAnimation(Colors.orange),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.directions_walk,
                        size: 40, color: Colors.orange),
                    const SizedBox(height: 8),
                    Text(
                      '$_steps / $_targetSteps',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          'WALK TO DISMISS',
          style: TextStyle(
            fontSize: 16,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),
        const SizedBox(height: 16),

        // Dev button to simulate
        TextButton(
          onPressed: () {
            setState(() {
              _steps++;
              if (_steps >= _targetSteps) {
                widget.onComplete();
              }
            });
          },
          child: Text(
            'Simulate Step (Dev)',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ),
      ],
    );
  }
}
