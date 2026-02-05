import '../content/quips.dart';
import '../models/alarm.dart';
import '../models/user_stats.dart';

class QuipEngine {
  String getWakeUpMessage(UserStats stats, {required bool snoozed, required int snoozeCount}) {
    if (snoozed) {
      return Quips.snoozeRoast(snoozeCount);
    }

    var message = Quips.randomWakeUpSuccess();

    // Add streak info if relevant
    if (stats.currentStreak > 0) {
      message += '\n\n${Quips.streakMessage(stats.currentStreak)}';
    }

    // Add time-based flavor (50% chance)
    final hour = DateTime.now().hour;
    if (DateTime.now().millisecond % 2 == 0) {
      message += '\n\n${Quips.timeBasedGreeting(hour)}';
    }

    return message;
  }

  String getChallengeIntro(ChallengeType type) {
    return Quips.challengeIntro(type);
  }

  String getChallengeComplete() {
    return Quips.randomChallengeComplete();
  }

  String getAlarmNotification() {
    return Quips.randomAlarmNotification();
  }

  String getStatsCommentary(UserStats stats) {
    final comments = <String>[];

    // Snooze rate commentary
    if (stats.snoozeRate == 0) {
      comments.add("Zero snoozes? Either a robot or a liar.");
    } else if (stats.snoozeRate < 20) {
      comments.add("Low snooze rate. You're actually trying.");
    } else if (stats.snoozeRate < 50) {
      comments.add("Moderate snooze habit. Room for improvement.");
    } else {
      comments.add("That snooze rate is... concerning.");
    }

    // Streak commentary
    if (stats.currentStreak >= 7) {
      comments.add("That streak though. Respect.");
    } else if (stats.currentStreak == 0 && stats.totalWakeUps > 5) {
      comments.add("No streak? We need to work on consistency.");
    }

    // Discipline score
    if (stats.disciplineScore < 30) {
      comments.add("Discipline score says 'work in progress.'");
    } else if (stats.disciplineScore < 60) {
      comments.add("Average discipline. You're not special yet.");
    } else if (stats.disciplineScore < 80) {
      comments.add("Solid discipline. Getting there.");
    } else {
      comments.add("Elite discipline score. Show off.");
    }

    return comments.isNotEmpty 
        ? comments[DateTime.now().second % comments.length]
        : "Stats don't lie. Neither do I.";
  }

  String getAchievementUnlockMessage(String achievementName) {
    return 'Achievement Unlocked: $achievementName. Add it to your resume.';
  }
}
