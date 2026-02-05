import type { ChallengeType } from '../store/alarmStore';

const random = <T>(arr: T[]): T => arr[Math.floor(Math.random() * arr.length)];

export const Quips = {
  // Wake Up Success (No Snooze)
  wakeUpSuccess: [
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
  ],

  // Snooze Roasts
  snoozeRoasts: [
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
  ],

  // Escalating multi-snooze roasts
  multiSnoozeRoasts: [
    "Two snoozes. We're entering concerning territory.",
    "Twice? Really? This is a pattern now.",
    "Three snoozes. You're speedrunning failure.",
    "Snooze hat trick. Congratulations, I guess.",
    "Four snoozes. At this point, why even set an alarm?",
    "You've snoozed enough times to qualify as a bear.",
    "Achievement unlocked: Disappointment. Impressive commitment.",
    "Five snoozes. New record. Wrong direction though.",
  ],

  // Challenge intros
  mathChallengeIntros: [
    "Time to prove you have a brain. Solve this.",
    "Math time. Your third grade teacher is watching.",
    "Calculate your way to freedom, recruit.",
    "Quick math. Even you can do this. Probably.",
    "Numbers don't lie. Unlike your 'I'll wake up early' promises.",
  ],

  shakeChallengeIntros: [
    "Shake like your dignity depends on it. Because it does.",
    "Shake the phone. Pretend it's your life choices.",
    "Movement detected as necessary. Shake it.",
    "Physics time. Apply force. Wake up.",
    "Shake it off. The sleep, not the responsibilities.",
  ],

  memoryChallengeIntros: [
    "Let's see if your brain survived the night.",
    "Memory check. Remember things? Prove it.",
    "Pattern recognition: engage your soggy morning brain.",
    "Your brain says it's ready. Your brain lies.",
    "Memory game. No pressure. (There's pressure.)",
  ],

  // Challenge complete
  challengeComplete: [
    "Challenge complete. You're marginally competent.",
    "Done. Was that so hard? Don't answer.",
    "Correct. Your brain technically functions.",
    "Challenge passed. Lower the celebration.",
    "You did it. I'd be impressed if the bar wasn't underground.",
    "Complete. Now do something useful with this momentum.",
    "Brain: online. Expectations: still low.",
    "Passed. Don't expect a medal.",
  ],

  // Random getters
  randomWakeUpSuccess: () => random(Quips.wakeUpSuccess),
  randomSnoozeRoast: () => random(Quips.snoozeRoasts),
  
  snoozeRoast: (count: number): string => {
    if (count >= 5) return Quips.multiSnoozeRoasts[Quips.multiSnoozeRoasts.length - 1];
    if (count >= 2) {
      const index = Math.min(count - 2, Quips.multiSnoozeRoasts.length - 1);
      return Quips.multiSnoozeRoasts[index];
    }
    return random(Quips.snoozeRoasts);
  },

  challengeIntro: (type: ChallengeType): string => {
    switch (type) {
      case 'math': return random(Quips.mathChallengeIntros);
      case 'shake': return random(Quips.shakeChallengeIntros);
      case 'memory': return random(Quips.memoryChallengeIntros);
      default: return "Just tap to dismiss. Even you can handle that.";
    }
  },

  randomChallengeComplete: () => random(Quips.challengeComplete),

  streakMessage: (days: number): string => {
    if (days === 1) return "Day 1. Everyone starts somewhere.";
    if (days === 2) return "Two days. A coincidence, not a pattern.";
    if (days === 3) return "Three days. Now we're getting somewhere.";
    if (days <= 6) return `${days} days. You might actually be changing.`;
    if (days === 7) return "One week. Official: you're not completely hopeless.";
    if (days <= 13) return `${days} days. Habit forming in progress.`;
    if (days === 14) return "Two weeks. This is becoming a thing.";
    if (days <= 29) return `${days} days. Your bed is starting to worry.`;
    if (days === 30) return "30 DAYS. You absolute legend.";
    return `${days} days. At this point, YOU'RE the alarm.`;
  },

  timeBasedGreeting: (hour: number): string => {
    if (hour >= 4 && hour < 6) return "Before dawn? Either ambitious or unhinged. I respect it.";
    if (hour >= 6 && hour < 7) return "0600. Peak productive hours. Don't waste them.";
    if (hour >= 7 && hour < 8) return "0700. Standard wake time. Standard human.";
    if (hour >= 8 && hour < 9) return "0800. Getting a late start there, recruit.";
    if (hour >= 9 && hour < 10) return "0900? Some people have been up for hours. Just saying.";
    if (hour >= 10 && hour < 12) return "Good... morning? Technically? Barely?";
    return "Time is a construct. But so are excuses.";
  },

  statsCommentary: (stats: { snoozeRate: number; currentStreak: number; disciplineScore: number; totalWakeUps: number }): string => {
    const comments: string[] = [];
    
    if (stats.snoozeRate === 0) {
      comments.push("Zero snoozes? Either a robot or a liar.");
    } else if (stats.snoozeRate < 20) {
      comments.push("Low snooze rate. You're actually trying.");
    } else if (stats.snoozeRate < 50) {
      comments.push("Moderate snooze habit. Room for improvement.");
    } else {
      comments.push("That snooze rate is... concerning.");
    }

    if (stats.currentStreak >= 7) {
      comments.push("That streak though. Respect.");
    } else if (stats.currentStreak === 0 && stats.totalWakeUps > 5) {
      comments.push("No streak? We need to work on consistency.");
    }

    if (stats.disciplineScore < 30) {
      comments.push("Discipline score says 'work in progress.'");
    } else if (stats.disciplineScore < 60) {
      comments.push("Average discipline. You're not special yet.");
    } else if (stats.disciplineScore < 80) {
      comments.push("Solid discipline. Getting there.");
    } else {
      comments.push("Elite discipline score. Show off.");
    }

    return comments[Math.floor(Math.random() * comments.length)] || "Stats don't lie. Neither do I.";
  },
};
