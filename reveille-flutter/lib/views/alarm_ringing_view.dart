import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/alarm_service.dart';
import '../services/quip_engine.dart';
import '../services/stats_service.dart';
import '../content/quips.dart';

class AlarmRingingView extends StatefulWidget {
  const AlarmRingingView({super.key});

  @override
  State<AlarmRingingView> createState() => _AlarmRingingViewState();
}

class _AlarmRingingViewState extends State<AlarmRingingView>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  String _currentQuip = '';
  bool _showQuip = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _loadQuip();
  }

  void _loadQuip() {
    final hour = DateTime.now().hour;
    _currentQuip = Quips.timeBasedGreeting(hour);

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() => _showQuip = true);
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final alarmService = context.watch<AlarmService>();
    final alarm = alarmService.activeAlarm;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Pulsing background gradient
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: _pulseAnimation.value,
                    colors: [
                      Colors.orange.withOpacity(0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              );
            },
          ),

          // Content
          SafeArea(
            child: Column(
              children: [
                const Spacer(),

                // Time
                Text(
                  _formatTime(DateTime.now()),
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.w100,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 16),

                // Alarm label
                if (alarm != null)
                  Text(
                    alarm.label.toUpperCase(),
                    style: TextStyle(
                      fontSize: 18,
                      letterSpacing: 4,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange[300],
                    ),
                  ),

                const SizedBox(height: 32),

                // Quip
                AnimatedOpacity(
                  opacity: _showQuip ? 1 : 0,
                  duration: const Duration(milliseconds: 500),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      _currentQuip,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),

                const Spacer(),

                // Snooze count warning
                if (alarmService.currentSnoozeCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Snoozes today: ${alarmService.currentSnoozeCount}',
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                      ),
                    ),
                  ),

                const SizedBox(height: 32),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Snooze button
                    _ActionButton(
                      icon: Icons.snooze,
                      label: 'Snooze',
                      color: Colors.grey[700]!,
                      onPressed: () => _handleSnooze(context),
                    ),

                    // Dismiss button
                    _ActionButton(
                      icon: Icons.wb_sunny,
                      label: alarm?.challengeType != null &&
                              alarm!.challengeType != ChallengeType.none
                          ? 'Challenge'
                          : "I'm Up",
                      color: Colors.orange,
                      textColor: Colors.black,
                      onPressed: () => _handleDismiss(context),
                    ),
                  ],
                ),

                const SizedBox(height: 60),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  Future<void> _handleSnooze(BuildContext context) async {
    final alarmService = context.read<AlarmService>();
    final statsService = context.read<StatsService>();

    // Show snooze roast before dismissing
    setState(() {
      _currentQuip = Quips.snoozeRoast(alarmService.currentSnoozeCount + 1);
    });

    await Future.delayed(const Duration(milliseconds: 1500));

    await alarmService.snooze();
    statsService.recordWakeUp(snoozed: true, firstAlarm: false);
  }

  void _handleDismiss(BuildContext context) {
    final alarmService = context.read<AlarmService>();
    final alarm = alarmService.activeAlarm;

    if (alarm != null && alarm.challengeType != ChallengeType.none) {
      alarmService.startChallenge();
    } else {
      final statsService = context.read<StatsService>();
      alarmService.dismissAlarm(snoozed: false);
      statsService.recordWakeUp(
        snoozed: false,
        firstAlarm: alarmService.currentSnoozeCount == 0,
      );
    }
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    this.textColor = Colors.white,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: textColor),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Import for ChallengeType
import '../models/alarm.dart';
