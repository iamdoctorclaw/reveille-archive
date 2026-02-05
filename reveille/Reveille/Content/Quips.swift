import Foundation

/// All the personality content for REVEILLE
/// Jake will expand these - placeholders for now
struct Quips {
    
    // MARK: - Wake Up Success (No Snooze)
    
    static let wakeUpSuccess = [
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
    ]
    
    // MARK: - Snooze Roasts
    
    static let snoozeRoasts = [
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
    ]
    
    // MARK: - Multiple Snoozes (Escalating)
    
    static let multiSnoozeRoasts = [
        // 2 snoozes
        "Two snoozes. We're entering concerning territory.",
        "Twice? Really? This is a pattern now.",
        // 3 snoozes
        "Three snoozes. You're speedrunning failure.",
        "Snooze hat trick. Congratulations, I guess.",
        // 4 snoozes
        "Four snoozes. At this point, why even set an alarm?",
        "You've snoozed enough times to qualify as a bear.",
        // 5+ snoozes (achievement unlocked: Disappointment)
        "Achievement unlocked: Disappointment. Impressive commitment.",
        "Five snoozes. New record. Wrong direction though.",
    ]
    
    // MARK: - Challenge Intros
    
    static let mathChallengeIntros = [
        "Time to prove you have a brain. Solve this.",
        "Math time. Your third grade teacher is watching.",
        "Calculate your way to freedom, recruit.",
        "Quick math. Even you can do this. Probably.",
        "Numbers don't lie. Unlike your 'I'll wake up early' promises.",
    ]
    
    static let shakeChallengeIntros = [
        "Shake like your dignity depends on it. Because it does.",
        "Shake the phone. Pretend it's your life choices.",
        "Movement detected as necessary. Shake it.",
        "Physics time. Apply force. Wake up.",
        "Shake it off. The sleep, not the responsibilities.",
    ]
    
    static let memoryChallengeIntros = [
        "Let's see if your brain survived the night.",
        "Memory check. Remember things? Prove it.",
        "Pattern recognition: engage your soggy morning brain.",
        "Your brain says it's ready. Your brain lies.",
        "Memory game. No pressure. (There's pressure.)",
    ]
    
    static let walkChallengeIntros = [
        "20 steps. That's basically nothing. Move.",
        "Walk it off. The sleepiness, the regrets, all of it.",
        "Your legs work, right? Prove it.",
        "Step count: 20. Current: 0. Math isn't hard.",
        "Evolution gave you bipedalism. Use it.",
    ]
    
    // MARK: - Challenge Complete
    
    static let challengeComplete = [
        "Challenge complete. You're marginally competent.",
        "Done. Was that so hard? Don't answer.",
        "Correct. Your brain technically functions.",
        "Challenge passed. Lower the celebration.",
        "You did it. I'd be impressed if the bar wasn't underground.",
        "Complete. Now do something useful with this momentum.",
        "Brain: online. Expectations: still low.",
        "Passed. Don't expect a medal.",
    ]
    
    // MARK: - Streak Messages
    
    static func streakMessage(days: Int) -> String {
        switch days {
        case 1:
            return "Day 1. Everyone starts somewhere."
        case 2:
            return "Two days. A coincidence, not a pattern."
        case 3:
            return "Three days. Now we're getting somewhere."
        case 4...6:
            return "\(days) days. You might actually be changing."
        case 7:
            return "One week. Official: you're not completely hopeless."
        case 8...13:
            return "\(days) days. Habit forming in progress."
        case 14:
            return "Two weeks. This is becoming a thing."
        case 15...29:
            return "\(days) days. Your bed is starting to worry."
        case 30:
            return "30 DAYS. You absolute legend."
        default:
            return "\(days) days. At this point, YOU'RE the alarm."
        }
    }
    
    // MARK: - Time-Based Greetings
    
    static func timeBasedGreeting(hour: Int) -> String {
        switch hour {
        case 4..<6:
            return "Before dawn? Either ambitious or unhinged. I respect it."
        case 6..<7:
            return "0600. Peak productive hours. Don't waste them."
        case 7..<8:
            return "0700. Standard wake time. Standard human."
        case 8..<9:
            return "0800. Getting a late start there, recruit."
        case 9..<10:
            return "0900? Some people have been up for hours. Just saying."
        case 10..<12:
            return "Good... morning? Technically? Barely?"
        default:
            return "Time is a construct. But so are excuses."
        }
    }
    
    // MARK: - Day-Based Messages
    
    static func dayBasedMessage(weekday: Int) -> String {
        switch weekday {
        case 1: // Sunday
            return "Sunday. Rest day doesn't mean sleep-all-day."
        case 2: // Monday
            return "Monday. The week won't conquer itself."
        case 3: // Tuesday  
            return "Tuesday. Monday's less dramatic sibling."
        case 4: // Wednesday
            return "Wednesday. Halfway there. Don't quit now."
        case 5: // Thursday
            return "Thursday. Friday's coming. Earn it."
        case 6: // Friday
            return "Friday. End the week strong."
        case 7: // Saturday
            return "Saturday wake-up? Impressive. Or sad. I'll decide later."
        default:
            return "Another day, another opportunity to disappoint me."
        }
    }
    
    // MARK: - Random Getter
    
    static func randomWakeUpSuccess() -> String {
        wakeUpSuccess.randomElement() ?? "You're awake. Barely."
    }
    
    static func randomSnoozeRoast() -> String {
        snoozeRoasts.randomElement() ?? "Snooze? Really?"
    }
    
    static func snoozeRoast(count: Int) -> String {
        if count >= 5 {
            return multiSnoozeRoasts.last ?? "Too many snoozes to count."
        } else if count >= 2 {
            let index = min(count - 2, multiSnoozeRoasts.count - 1)
            return multiSnoozeRoasts[index]
        }
        return randomSnoozeRoast()
    }
    
    static func challengeIntro(for type: ChallengeType) -> String {
        switch type {
        case .math:
            return mathChallengeIntros.randomElement() ?? "Math time."
        case .shake:
            return shakeChallengeIntros.randomElement() ?? "Shake it."
        case .memory:
            return memoryChallengeIntros.randomElement() ?? "Remember things."
        case .walk:
            return walkChallengeIntros.randomElement() ?? "Walk."
        case .none:
            return "Just tap to dismiss. Even you can handle that."
        }
    }
    
    static func randomChallengeComplete() -> String {
        challengeComplete.randomElement() ?? "Done."
    }
}
