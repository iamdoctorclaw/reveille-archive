import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_stats.dart';

class StatsService extends ChangeNotifier {
  late Box<UserStats> _statsBox;
  UserStats? _stats;

  StatsService() {
    _statsBox = Hive.box<UserStats>('stats');
    _loadOrCreateStats();
  }

  UserStats get stats {
    _stats ??= _loadOrCreateStats();
    return _stats!;
  }

  UserStats _loadOrCreateStats() {
    if (_statsBox.isEmpty) {
      final newStats = UserStats();
      _statsBox.put('main', newStats);
      _stats = newStats;
    } else {
      _stats = _statsBox.get('main');
    }
    return _stats!;
  }

  void recordWakeUp({required bool snoozed, required bool firstAlarm}) {
    stats.recordWakeUp(snoozed: snoozed, firstAlarm: firstAlarm);
    _checkAchievements();
    notifyListeners();
  }

  void recordChallengeCompleted() {
    stats.recordChallengeCompleted();
    _checkAchievements();
    notifyListeners();
  }

  void _checkAchievements() {
    final s = stats;

    // First wake
    if (s.totalWakeUps >= 1) {
      s.unlockAchievement('first_wake');
    }

    // Streaks
    if (s.currentStreak >= 7) {
      s.unlockAchievement('streak_7');
    }
    if (s.currentStreak >= 30) {
      s.unlockAchievement('streak_30');
    }

    // Snooze-free (would need to track consecutive no-snooze days)
    // This is simplified - would need more tracking

    // Challenges
    if (s.challengesCompleted >= 50) {
      s.unlockAchievement('math_master');
      s.unlockAchievement('shake_champion');
    }

    // Early bird - would need to check wake time
    final now = DateTime.now();
    if (now.hour < 6) {
      s.unlockAchievement('early_bird');
    }
  }

  String getStatsCommentary() {
    final s = stats;
    final comments = <String>[];

    // Snooze rate commentary
    if (s.snoozeRate == 0) {
      comments.add("Zero snoozes? Either a robot or a liar.");
    } else if (s.snoozeRate < 20) {
      comments.add("Low snooze rate. You're actually trying.");
    } else if (s.snoozeRate < 50) {
      comments.add("Moderate snooze habit. Room for improvement.");
    } else {
      comments.add("That snooze rate is... concerning.");
    }

    // Streak commentary
    if (s.currentStreak >= 7) {
      comments.add("That streak though. Respect.");
    } else if (s.currentStreak == 0 && s.totalWakeUps > 5) {
      comments.add("No streak? We need to work on consistency.");
    }

    // Discipline score
    if (s.disciplineScore < 30) {
      comments.add("Discipline score says 'work in progress.'");
    } else if (s.disciplineScore < 60) {
      comments.add("Average discipline. You're not special yet.");
    } else if (s.disciplineScore < 80) {
      comments.add("Solid discipline. Getting there.");
    } else {
      comments.add("Elite discipline score. Show off.");
    }

    if (comments.isEmpty) {
      return "Stats don't lie. Neither do I.";
    }

    return comments[DateTime.now().second % comments.length];
  }
}
