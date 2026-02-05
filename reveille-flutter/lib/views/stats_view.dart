import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/stats_service.dart';
import '../services/quip_engine.dart';
import '../models/user_stats.dart';

class StatsView extends StatelessWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stats'),
      ),
      body: Consumer<StatsService>(
        builder: (context, statsService, child) {
          final stats = statsService.stats;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _DisciplineScoreCard(stats: stats),
                const SizedBox(height: 20),
                _QuickStatsGrid(stats: stats),
                const SizedBox(height: 20),
                _StreakCard(stats: stats),
                const SizedBox(height: 20),
                _CommentaryCard(statsService: statsService),
                const SizedBox(height: 20),
                _AchievementsSection(stats: stats),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DisciplineScoreCard extends StatelessWidget {
  final UserStats stats;

  const _DisciplineScoreCard({required this.stats});

  Color get _scoreColor {
    if (stats.disciplineScore < 30) return Colors.red;
    if (stats.disciplineScore < 60) return Colors.yellow;
    if (stats.disciplineScore < 80) return Colors.green;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              'DISCIPLINE SCORE',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 2,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 150,
              height: 150,
              child: Stack(
                children: [
                  CircularProgressIndicator(
                    value: stats.disciplineScore / 100,
                    strokeWidth: 12,
                    backgroundColor: Colors.grey[800],
                    valueColor: AlwaysStoppedAnimation(_scoreColor),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${stats.disciplineScore}',
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '/ 100',
                          style: TextStyle(color: Colors.grey[500]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              stats.rank,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _scoreColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickStatsGrid extends StatelessWidget {
  final UserStats stats;

  const _QuickStatsGrid({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.wb_sunny,
            iconColor: Colors.orange,
            value: '${stats.totalWakeUps}',
            label: 'Wake-Ups',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.bolt,
            iconColor: Colors.green,
            value: '${stats.firstAlarmRate.toStringAsFixed(0)}%',
            label: 'First Alarm',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: iconColor, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final UserStats stats;

  const _StreakCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CURRENT STREAK',
                    style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 1,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '${stats.currentStreak}',
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'days',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'BEST',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1,
                    color: Colors.grey[500],
                  ),
                ),
                Text(
                  '${stats.longestStreak}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CommentaryCard extends StatelessWidget {
  final StatsService statsService;

  const _CommentaryCard({required this.statsService});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.format_quote, color: Colors.orange),
            const SizedBox(height: 8),
            Text(
              statsService.getStatsCommentary(),
              style: const TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '— The Sergeant',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementsSection extends StatelessWidget {
  final UserStats stats;

  const _AchievementsSection({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ACHIEVEMENTS',
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 2,
            color: Colors.grey[500],
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: Achievement.all.length,
          itemBuilder: (context, index) {
            final achievement = Achievement.all[index];
            final isUnlocked = stats.hasAchievement(achievement.id);

            return Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Opacity(
                opacity: isUnlocked ? 1 : 0.4,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _getIconData(achievement.icon),
                      color: isUnlocked ? Colors.orange : Colors.grey,
                      size: 28,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      achievement.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  IconData _getIconData(String name) {
    final icons = {
      'wb_sunny': Icons.wb_sunny,
      'front_hand': Icons.front_hand,
      'military_tech': Icons.military_tech,
      'local_fire_department': Icons.local_fire_department,
      'bolt': Icons.bolt,
      'flutter_dash': Icons.flutter_dash,
      'functions': Icons.functions,
      'vibration': Icons.vibration,
      'sentiment_very_dissatisfied': Icons.sentiment_very_dissatisfied,
      'calendar_today': Icons.calendar_today,
    };
    return icons[name] ?? Icons.star;
  }
}
