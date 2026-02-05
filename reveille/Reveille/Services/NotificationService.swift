import Foundation
import UserNotifications

class NotificationService {
    static let shared = NotificationService()
    
    private init() {}
    
    // MARK: - Authorization
    
    func requestAuthorization() async -> Bool {
        do {
            let options: UNAuthorizationOptions = [.alert, .sound, .badge, .criticalAlert]
            return try await UNUserNotificationCenter.current().requestAuthorization(options: options)
        } catch {
            print("Notification authorization error: \(error)")
            return false
        }
    }
    
    func checkAuthorizationStatus() async -> UNAuthorizationStatus {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        return settings.authorizationStatus
    }
    
    // MARK: - Scheduling
    
    func scheduleAlarm(_ alarm: Alarm) async {
        // Remove any existing notifications for this alarm
        await cancelAlarm(alarm)
        
        guard alarm.isEnabled else { return }
        
        let content = UNMutableNotificationContent()
        content.title = "REVEILLE"
        content.body = await MainActor.run { QuipEngine.shared.getAlarmNotificationBody() }
        content.sound = UNNotificationSound(named: UNNotificationSoundName("\(alarm.soundName).wav"))
        content.categoryIdentifier = "ALARM"
        content.interruptionLevel = .timeSensitive
        
        // Add alarm ID to userInfo for handling
        content.userInfo = ["alarmId": alarm.id.uuidString]
        
        let calendar = Calendar.current
        var dateComponents = calendar.dateComponents([.hour, .minute], from: alarm.time)
        
        if alarm.repeatDays.isEmpty {
            // One-time alarm
            let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)
            let request = UNNotificationRequest(
                identifier: alarm.id.uuidString,
                content: content,
                trigger: trigger
            )
            
            do {
                try await UNUserNotificationCenter.current().add(request)
            } catch {
                print("Failed to schedule alarm: \(error)")
            }
        } else {
            // Repeating alarm - create one notification per day
            for weekday in alarm.repeatDays {
                dateComponents.weekday = weekday + 1 // Apple's weekday is 1-indexed, Sunday = 1
                
                let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request = UNNotificationRequest(
                    identifier: "\(alarm.id.uuidString)-\(weekday)",
                    content: content,
                    trigger: trigger
                )
                
                do {
                    try await UNUserNotificationCenter.current().add(request)
                } catch {
                    print("Failed to schedule repeating alarm: \(error)")
                }
            }
        }
    }
    
    func cancelAlarm(_ alarm: Alarm) async {
        var identifiers = [alarm.id.uuidString]
        
        // Also remove day-specific notifications for repeating alarms
        for weekday in 0..<7 {
            identifiers.append("\(alarm.id.uuidString)-\(weekday)")
        }
        
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: identifiers)
    }
    
    func cancelAllAlarms() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
    
    // MARK: - Snooze
    
    func scheduleSnooze(for alarm: Alarm, minutes: Int = 9) async {
        let content = UNMutableNotificationContent()
        content.title = "REVEILLE - SNOOZE OVER"
        content.body = Quips.randomSnoozeRoast()
        content.sound = UNNotificationSound(named: UNNotificationSoundName("\(alarm.soundName).wav"))
        content.categoryIdentifier = "ALARM"
        content.interruptionLevel = .timeSensitive
        content.userInfo = ["alarmId": alarm.id.uuidString, "isSnooze": true]
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: TimeInterval(minutes * 60), repeats: false)
        let request = UNNotificationRequest(
            identifier: "\(alarm.id.uuidString)-snooze",
            content: content,
            trigger: trigger
        )
        
        do {
            try await UNUserNotificationCenter.current().add(request)
        } catch {
            print("Failed to schedule snooze: \(error)")
        }
    }
}
