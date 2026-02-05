import 'dart:math';
import '../models/alarm.dart';

/// All personality content for REVEILLE
/// Expand these with more quips over time
class Quips {
  static final _random = Random();

  // MARK: - Wake Up Success (No Snooze)

  static const wakeUpSuccess = [
    "You're vertical. Acceptable. Don't let it go to your head.",
    "First alarm? Look at you, functioning like a real human.",
    "0600 and conscious. The bare minimum achieved.",
    "You actually got up. I had my doubts.",
    "Rise and shine, recruit. You're only 30% disappointing today.",
    "The sun waited for you. Don't make it a habit.",
    "Wow, you're awake. Alert the media.",
    "Day started. World domination begins... after coffee.",
    "Your ancestors survived plagues for this. Don't waste it.",
    "Up and at 'em. Your bed will miss you. I won't.",
    "Consciousness achieved. Humanity status: pending.",
    "You did it. I'd clap but I don't have hands.",
    "First try? Either you're improving or the bar was underground.",
    "Look who decided to join the living.",
    "Morning, recruit. Today's mission: don't disappoint me.",
  ];

  // MARK: - Snooze Roasts

  static const snoozeRoasts = [
    "SNOOZE?! I'll remember this act of weakness.",
    "Oh, you need 'five more minutes'? So did your potential.",
    "The snooze button: for people who like disappointing themselves slowly.",
    "That's one snooze. Your dignity can handle maybe two more.",
    "Somewhere, a morning person just judged you.",
    "Snooze noted. Adding to your permanent record.",
    "Every snooze costs you respect points. You had so few.",
    "Your future self is already mad at you.",
    "Fine. Sleep. See if the rent pays itself.",
    "That snooze? That's why you're not where you want to be.",
    "Bold choice. Let's see how that plays out.",
    "Another snooze? At this rate, you'll be ready by lunch.",
    "Sleep now, regret later. The classic combo.",
    "I'm not mad. I'm just disappointed. Actually, I'm both.",
    "Your pillow doesn't love you. It's using you.",
  ];

  // MARK: - Multiple Snoozes (Escalating)

  static const multiSnoozeRoasts = [
    "Two snoozes. We're entering concerning territory.",
    "Twice? Really? This is a pattern now.",
    "Three snoozes. You're speedrunning failure.",
    "Snooze hat trick. Congratulations, I guess.",
    "Four snoozes. At this point, why even set an alarm?",
    "You've snoozed enough times to qualify as a bear.",
    "Achievement unlocked: Disappointment. Impressive commitment.",
    "Five snoozes. New record. Wrong direction though.",
  ];

  // MARK: - Challenge Intros

  static const mathChallengeIntros = [
    "Time to prove you have a brain. Solve this.",
    "Math time. Your third grade teacher is watching.",
    "Calculate your way to freedom, recruit.",
    "Quick math. Even you can do this. Probably.",
    "Numbers don't lie. Unlike your 'I'll wake up early' promises.",
  ];

  static const shakeChallengeIntros = [
    "Shake like your dignity depends on it. Because it does.",
    "Shake the phone. Pretend it's your life choices.",
    "Movement detected as necessary. Shake it.",
    "Physics time. Apply force. Wake up.",
    "Shake it off. The sleep, not the responsibilities.",
  ];

  static const memoryChallengeIntros = [
    "Let's see if your brain survived the night.",
    "Memory check. Remember things? Prove it.",
    "Pattern recognition: engage your soggy morning brain.",
    "Your brain says it's ready. Your brain lies.",
    "Memory game. No pressure. (There's pressure.)",
  ];

  static const walkChallengeIntros = [
    "20 steps. That's basically nothing. Move.",
    "Walk it off. The sleepiness, the regrets, all of it.",
    "Your legs work, right? Prove it.",
    "Step count: 20. Current: 0. Math isn't hard.",
    "Evolution gave you bipedalism. Use it.",
  ];

  // MARK: - Challenge Complete

  static const challengeComplete = [
    "Challenge complete. You're marginally competent.",
    "Done. Was that so hard? Don't answer.",
    "Correct. Your brain technically functions.",
    "Challenge passed. Lower the celebration.",
    "You did it. I'd be impressed if the bar wasn't underground.",
    "Complete. Now do something useful with this momentum.",
    "Brain: online. Expectations: still low.",
    "Passed. Don't expect a medal.",
  ];

  // MARK: - Notification Messages

  static const alarmNotifications = [
    "WAKE UP! Your future self is counting on you.",
    "Time to rise, recruit. Don't make me come in there.",
    "The alarm has spoken. Obey.",
    "Morning! (That's an order, not a greeting.)",
    "Up and at 'em. The world won't conquer itself.",
  ];

  // MARK: - Streak Messages

  static String streakMessage(int days) {
    if (days == 1) return "Day 1. Everyone starts somewhere.";
    if (days == 2) return "Two days. A coincidence, not a pattern.";
    if (days == 3) return "Three days. Now we're getting somewhere.";
    if (days <= 6) return "$days days. You might actually be changing.";
    if (days == 7) return "One week. Official: you're not completely hopeless.";
    if (days <= 13) return "$days days. Habit forming in progress.";
    if (days == 14) return "Two weeks. This is becoming a thing.";
    if (days <= 29) return "$days days. Your bed is starting to worry.";
    if (days == 30) return "30 DAYS. You absolute legend.";
    return "$days days. At this point, YOU'RE the alarm.";
  }

  // MARK: - Time-Based Greetings

  static String timeBasedGreeting(int hour) {
    if (hour >= 4 && hour < 6) {
      return "Before dawn? Either ambitious or unhinged. I respect it.";
    }
    if (hour >= 6 && hour < 7) {
      return "0600. Peak productive hours. Don't waste them.";
    }
    if (hour >= 7 && hour < 8) {
      return "0700. Standard wake time. Standard human.";
    }
    if (hour >= 8 && hour < 9) {
      return "0800. Getting a late start there, recruit.";
    }
    if (hour >= 9 && hour < 10) {
      return "0900? Some people have been up for hours. Just saying.";
    }
    if (hour >= 10 && hour < 12) {
      return "Good... morning? Technically? Barely?";
    }
    return "Time is a construct. But so are excuses.";
  }

  // MARK: - Day-Based Messages

  static String dayBasedMessage(int weekday) {
    switch (weekday) {
      case DateTime.sunday:
        return "Sunday. Rest day doesn't mean sleep-all-day.";
      case DateTime.monday:
        return "Monday. The week won't conquer itself.";
      case DateTime.tuesday:
        return "Tuesday. Monday's less dramatic sibling.";
      case DateTime.wednesday:
        return "Wednesday. Halfway there. Don't quit now.";
      case DateTime.thursday:
        return "Thursday. Friday's coming. Earn it.";
      case DateTime.friday:
        return "Friday. End the week strong.";
      case DateTime.saturday:
        return "Saturday wake-up? Impressive. Or sad. I'll decide later.";
      default:
        return "Another day, another opportunity to disappoint me.";
    }
  }

  // MARK: - Random Getters

  static String randomWakeUpSuccess() {
    return wakeUpSuccess[_random.nextInt(wakeUpSuccess.length)];
  }

  static String randomSnoozeRoast() {
    return snoozeRoasts[_random.nextInt(snoozeRoasts.length)];
  }

  static String snoozeRoast(int count) {
    if (count >= 5) return multiSnoozeRoasts.last;
    if (count >= 2) {
      final index = (count - 2).clamp(0, multiSnoozeRoasts.length - 1);
      return multiSnoozeRoasts[index];
    }
    return randomSnoozeRoast();
  }

  static String challengeIntro(ChallengeType type) {
    switch (type) {
      case ChallengeType.math:
        return mathChallengeIntros[_random.nextInt(mathChallengeIntros.length)];
      case ChallengeType.shake:
        return shakeChallengeIntros[_random.nextInt(shakeChallengeIntros.length)];
      case ChallengeType.memory:
        return memoryChallengeIntros[_random.nextInt(memoryChallengeIntros.length)];
      case ChallengeType.walk:
        return walkChallengeIntros[_random.nextInt(walkChallengeIntros.length)];
      case ChallengeType.none:
        return "Just tap to dismiss. Even you can handle that.";
    }
  }

  static String randomChallengeComplete() {
    return challengeComplete[_random.nextInt(challengeComplete.length)];
  }

  static String randomAlarmNotification() {
    return alarmNotifications[_random.nextInt(alarmNotifications.length)];
  }
}
