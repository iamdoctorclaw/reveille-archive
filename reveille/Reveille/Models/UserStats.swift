import Foundation
import SwiftData

@Model
final class UserStats {
    var id: UUID
    var totalWakeUps: Int
    var firstAlarmSuccesses: Int
    var totalSnoozes: Int
    var currentStreak: Int
    var longestStreak: Int
    var challengesCompleted: Int
    var disciplineScore: Int
    var lastWakeUp: Date?
    var joinedAt: Date
    
    init() {
        self.id = UUID()
        self.totalWakeUps = 0
        self.firstAlarmSuccesses = 0
        self.totalSnoozes = 0
        self.currentStreak = 0
        self.longestStreak = 0
        self.challengesCompleted = 0
        self.disciplineScore = 50 // Start neutral
        self.lastWakeUp = nil
        self.joinedAt = Date()
    }
    
    var snoozeRate: Double {
        guard totalWakeUps > 0 else { return 0 }
        return Double(totalSnoozes) / Double(totalWakeUps) * 100
    }
    
    var firstAlarmRate: Double {
        guard totalWakeUps > 0 else { return 0 }
        return Double(firstAlarmSuccesses) / Double(totalWakeUps) * 100
    }
    
    var rank: String {
        switch disciplineScore {
        case 0..<20: return "Civilian Sleeper"
        case 20..<40: return "Drowsy Recruit"
        case 40..<60: return "Functional Human"
        case 60..<80: return "Morning Soldier"
        case 80..<95: return "Rise Commander"
        default: return "Legendary Early Bird"
        }
    }
    
    func recordWakeUp(snoozed: Bool, firstAlarm: Bool) {
        totalWakeUps += 1
        
        if snoozed {
            totalSnoozes += 1
            disciplineScore = max(0, disciplineScore - 5)
            currentStreak = 0
        } else {
            disciplineScore = min(100, disciplineScore + 3)
            currentStreak += 1
            longestStreak = max(longestStreak, currentStreak)
        }
        
        if firstAlarm {
            firstAlarmSuccesses += 1
            disciplineScore = min(100, disciplineScore + 2)
        }
        
        lastWakeUp = Date()
    }
    
    func recordChallengeCompleted() {
        challengesCompleted += 1
        disciplineScore = min(100, disciplineScore + 1)
    }
}

@Model
final class Achievement {
    var id: String
    var name: String
    var achievementDescription: String
    var iconName: String
    var isUnlocked: Bool
    var unlockedAt: Date?
    
    init(id: String, name: String, description: String, iconName: String) {
        self.id = id
        self.name = name
        self.achievementDescription = description
        self.iconName = iconName
        self.isUnlocked = false
        self.unlockedAt = nil
    }
    
    func unlock() {
        guard !isUnlocked else { return }
        isUnlocked = true
        unlockedAt = Date()
    }
}

// Default achievements
extension Achievement {
    static let defaults: [(id: String, name: String, description: String, icon: String)] = [
        ("first_wake", "First Light", "Complete your first wake-up", "sunrise"),
        ("no_snooze_3", "Snooze Who?", "3 days without snoozing", "hand.raised"),
        ("no_snooze_7", "Snooze Destroyer", "7 days without snoozing", "hand.raised.fill"),
        ("streak_7", "Week Warrior", "7-day wake-up streak", "flame"),
        ("streak_30", "The Machine", "30-day wake-up streak", "bolt.fill"),
        ("early_bird", "Early Bird", "Wake up before 6 AM", "bird"),
        ("math_master", "Math Master", "Complete 50 math challenges", "function"),
        ("shake_champion", "Shake Champion", "Complete 50 shake challenges", "waveform"),
        ("disappointment", "Disappointment", "Hit snooze 5 times in one morning", "moon.zzz"),
        ("weekend_warrior", "Weekend Warrior", "Wake up same time on weekend", "calendar"),
    ]
}
