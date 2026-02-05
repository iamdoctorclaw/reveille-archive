import Foundation
import SwiftUI

/// Handles contextual quip selection based on user state, time, streaks, etc.
@MainActor
class QuipEngine: ObservableObject {
    static let shared = QuipEngine()
    
    @Published var currentQuip: String = ""
    @Published var personalityLevel: Int = 2 // 1-4 scale
    
    private init() {}
    
    // MARK: - Wake Up Messages
    
    func getWakeUpMessage(stats: UserStats, snoozed: Bool, snoozeCount: Int) -> String {
        if snoozed {
            return Quips.snoozeRoast(count: snoozeCount)
        }
        
        var message = Quips.randomWakeUpSuccess()
        
        // Add streak info if relevant
        if stats.currentStreak > 0 {
            message += "\n\n" + Quips.streakMessage(days: stats.currentStreak)
        }
        
        // Add time-based flavor
        let hour = Calendar.current.component(.hour, from: Date())
        if Bool.random() { // 50% chance to add time comment
            message += "\n\n" + Quips.timeBasedGreeting(hour: hour)
        }
        
        return message
    }
    
    func getChallengeIntro(type: ChallengeType) -> String {
        return Quips.challengeIntro(for: type)
    }
    
    func getChallengeComplete() -> String {
        return Quips.randomChallengeComplete()
    }
    
    // MARK: - Notification Messages
    
    func getAlarmNotificationBody() -> String {
        let options = [
            "WAKE UP! Your future self is counting on you.",
            "Time to rise, recruit. Don't make me come in there.",
            "The alarm has spoken. Obey.",
            "Morning! (That's an order, not a greeting.)",
            "Up and at 'em. The world won't conquer itself.",
        ]
        return options.randomElement() ?? "Wake up."
    }
    
    // MARK: - Stats Commentary
    
    func getStatsCommentary(stats: UserStats) -> String {
        var comments: [String] = []
        
        // Snooze rate commentary
        switch stats.snoozeRate {
        case 0:
            comments.append("Zero snoozes? Either a robot or a liar.")
        case 0..<20:
            comments.append("Low snooze rate. You're actually trying.")
        case 20..<50:
            comments.append("Moderate snooze habit. Room for improvement.")
        default:
            comments.append("That snooze rate is... concerning.")
        }
        
        // Streak commentary
        if stats.currentStreak >= 7 {
            comments.append("That streak though. Respect.")
        } else if stats.currentStreak == 0 && stats.totalWakeUps > 5 {
            comments.append("No streak? We need to work on consistency.")
        }
        
        // Discipline score
        switch stats.disciplineScore {
        case 0..<30:
            comments.append("Discipline score says 'work in progress.'")
        case 30..<60:
            comments.append("Average discipline. You're not special yet.")
        case 60..<80:
            comments.append("Solid discipline. Getting there.")
        default:
            comments.append("Elite discipline score. Show off.")
        }
        
        return comments.randomElement() ?? "Stats don't lie. Neither do I."
    }
    
    // MARK: - Achievement Messages
    
    func getAchievementUnlockMessage(achievementName: String) -> String {
        return "Achievement Unlocked: \(achievementName). Add it to your resume."
    }
}
