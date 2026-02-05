import Foundation
import SwiftUI
import SwiftData

@MainActor
class AlarmManager: ObservableObject {
    static let shared = AlarmManager()
    
    @Published var activeAlarm: Alarm?
    @Published var isAlarmRinging: Bool = false
    @Published var currentSnoozeCount: Int = 0
    @Published var showChallenge: Bool = false
    
    private init() {}
    
    // MARK: - Alarm Lifecycle
    
    func triggerAlarm(_ alarm: Alarm) {
        activeAlarm = alarm
        isAlarmRinging = true
        currentSnoozeCount = 0
    }
    
    func snooze() async {
        guard let alarm = activeAlarm else { return }
        
        currentSnoozeCount += 1
        alarm.snoozeCount += 1
        
        // Schedule snooze notification
        await NotificationService.shared.scheduleSnooze(for: alarm)
        
        isAlarmRinging = false
        // Keep activeAlarm set so we track it's snoozed
    }
    
    func startChallenge() {
        showChallenge = true
    }
    
    func completeChallenge() {
        showChallenge = false
        dismissAlarm(snoozed: false)
    }
    
    func dismissAlarm(snoozed: Bool) {
        guard let alarm = activeAlarm else { return }
        
        // Reset alarm state
        alarm.snoozeCount = 0
        
        isAlarmRinging = false
        activeAlarm = nil
        showChallenge = false
        
        if !snoozed {
            currentSnoozeCount = 0
        }
    }
    
    // MARK: - Alarm CRUD
    
    func createAlarm(time: Date, label: String, repeatDays: [Int], challengeType: ChallengeType, context: ModelContext) -> Alarm {
        let alarm = Alarm(
            time: time,
            label: label,
            repeatDays: repeatDays,
            challengeType: challengeType
        )
        context.insert(alarm)
        
        Task {
            await NotificationService.shared.scheduleAlarm(alarm)
        }
        
        return alarm
    }
    
    func updateAlarm(_ alarm: Alarm) {
        Task {
            await NotificationService.shared.scheduleAlarm(alarm)
        }
    }
    
    func deleteAlarm(_ alarm: Alarm, context: ModelContext) {
        Task {
            await NotificationService.shared.cancelAlarm(alarm)
        }
        context.delete(alarm)
    }
    
    func toggleAlarm(_ alarm: Alarm) {
        alarm.isEnabled.toggle()
        Task {
            if alarm.isEnabled {
                await NotificationService.shared.scheduleAlarm(alarm)
            } else {
                await NotificationService.shared.cancelAlarm(alarm)
            }
        }
    }
}
