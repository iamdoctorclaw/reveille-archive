import 'package:hive/hive.dart';

part 'user_stats.g.dart';

@HiveType(typeId: 2)
class UserStats extends HiveObject {
  @HiveField(0)
  int totalWakeUps;

  @HiveField(1)
  int firstAlarmSuccesses;

  @HiveField(2)
  int totalSnoozes;

  @HiveField(3)
  int currentStreak;

  @HiveField(4)
  int longestStreak;

  @HiveField(5)
  int challengesCompleted;

  @HiveField(6)
  int disciplineScore;

  @HiveField(7)
  DateTime? lastWakeUp;

  @HiveField(8)
  DateTime joinedAt;

  @HiveField(9)
  List<String> unlockedAchievements;

  UserStats({
    this.totalWakeUps = 0,
    this.firstAlarmSuccesses = 0,
    this.totalSnoozes = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.challengesCompleted = 0,
    this.disciplineScore = 50,
    this.lastWakeUp,
    DateTime? joinedAt,
    this.unlockedAchievements = const [],
  }) : joinedAt = joinedAt ?? DateTime.now();

  double get snoozeRate {
    if (totalWakeUps == 0) return 0;
    return (totalSnoozes / totalWakeUps) * 100;
  }

  double get firstAlarmRate {
    if (totalWakeUps == 0) return 0;
    return (firstAlarmSuccesses / totalWakeUps) * 100;
  }

  String get rank {
    if (disciplineScore < 20) return 'Civilian Sleeper';
    if (disciplineScore < 40) return 'Drowsy Recruit';
    if (disciplineScore < 60) return 'Functional Human';
    if (disciplineScore < 80) return 'Morning Soldier';
    if (disciplineScore < 95) return 'Rise Commander';
    return 'Legendary Early Bird';
  }

  void recordWakeUp({required bool snoozed, required bool firstAlarm}) {
    totalWakeUps++;

    if (snoozed) {
      totalSnoozes++;
      disciplineScore = (disciplineScore - 5).clamp(0, 100);
      currentStreak = 0;
    } else {
      disciplineScore = (disciplineScore + 3).clamp(0, 100);
      currentStreak++;
      if (currentStreak > longestStreak) {
        longestStreak = currentStreak;
      }
    }

    if (firstAlarm) {
      firstAlarmSuccesses++;
      disciplineScore = (disciplineScore + 2).clamp(0, 100);
    }

    lastWakeUp = DateTime.now();
    save();
  }

  void recordChallengeCompleted() {
    challengesCompleted++;
    disciplineScore = (disciplineScore + 1).clamp(0, 100);
    save();
  }

  void unlockAchievement(String achievementId) {
    if (!unlockedAchievements.contains(achievementId)) {
      unlockedAchievements = [...unlockedAchievements, achievementId];
      save();
    }
  }

  bool hasAchievement(String achievementId) {
    return unlockedAchievements.contains(achievementId);
  }
}

class Achievement {
  final String id;
  final String name;
  final String description;
  final String icon;

  const Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
  });

  static const List<Achievement> all = [
    Achievement(
      id: 'first_wake',
      name: 'First Light',
      description: 'Complete your first wake-up',
      icon: 'wb_sunny',
    ),
    Achievement(
      id: 'no_snooze_3',
      name: 'Snooze Who?',
      description: '3 days without snoozing',
      icon: 'front_hand',
    ),
    Achievement(
      id: 'no_snooze_7',
      name: 'Snooze Destroyer',
      description: '7 days without snoozing',
      icon: 'military_tech',
    ),
    Achievement(
      id: 'streak_7',
      name: 'Week Warrior',
      description: '7-day wake-up streak',
      icon: 'local_fire_department',
    ),
    Achievement(
      id: 'streak_30',
      name: 'The Machine',
      description: '30-day wake-up streak',
      icon: 'bolt',
    ),
    Achievement(
      id: 'early_bird',
      name: 'Early Bird',
      description: 'Wake up before 6 AM',
      icon: 'flutter_dash',
    ),
    Achievement(
      id: 'math_master',
      name: 'Math Master',
      description: 'Complete 50 math challenges',
      icon: 'functions',
    ),
    Achievement(
      id: 'shake_champion',
      name: 'Shake Champion',
      description: 'Complete 50 shake challenges',
      icon: 'vibration',
    ),
    Achievement(
      id: 'disappointment',
      name: 'Disappointment',
      description: 'Hit snooze 5 times in one morning',
      icon: 'sentiment_very_dissatisfied',
    ),
    Achievement(
      id: 'weekend_warrior',
      name: 'Weekend Warrior',
      description: 'Wake up same time on weekend',
      icon: 'calendar_today',
    ),
  ];
}
