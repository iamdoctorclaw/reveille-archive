import Foundation
import SwiftData

@Model
final class Alarm {
    var id: UUID
    var time: Date
    var label: String
    var isEnabled: Bool
    var repeatDays: [Int] // 0 = Sunday, 6 = Saturday
    var challengeType: ChallengeType
    var soundName: String
    var snoozeCount: Int
    var createdAt: Date
    
    init(
        time: Date,
        label: String = "Alarm",
        isEnabled: Bool = true,
        repeatDays: [Int] = [],
        challengeType: ChallengeType = .none,
        soundName: String = "sergeant_default"
    ) {
        self.id = UUID()
        self.time = time
        self.label = label
        self.isEnabled = isEnabled
        self.repeatDays = repeatDays
        self.challengeType = challengeType
        self.soundName = soundName
        self.snoozeCount = 0
        self.createdAt = Date()
    }
    
    var timeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: time)
    }
    
    var repeatDescription: String {
        if repeatDays.isEmpty {
            return "One time"
        }
        if repeatDays.count == 7 {
            return "Every day"
        }
        if repeatDays == [1, 2, 3, 4, 5] {
            return "Weekdays"
        }
        if repeatDays == [0, 6] {
            return "Weekends"
        }
        let dayNames = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
        return repeatDays.sorted().map { dayNames[$0] }.joined(separator: ", ")
    }
}

enum ChallengeType: String, Codable, CaseIterable {
    case none = "None"
    case math = "Math Problem"
    case shake = "Shake Phone"
    case memory = "Memory Game"
    case walk = "Walk Steps"
    
    var description: String {
        switch self {
        case .none: return "Just dismiss"
        case .math: return "Solve math to dismiss"
        case .shake: return "Shake phone to dismiss"
        case .memory: return "Memory game to dismiss"
        case .walk: return "Walk 20 steps to dismiss"
        }
    }
    
    var iconName: String {
        switch self {
        case .none: return "hand.tap"
        case .math: return "function"
        case .shake: return "iphone.gen3.radiowaves.left.and.right"
        case .memory: return "brain.head.profile"
        case .walk: return "figure.walk"
        }
    }
}
