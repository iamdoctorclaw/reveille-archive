import SwiftUI
import SwiftData
import UserNotifications

@main
struct RevelleApp: App {
    let container: ModelContainer
    
    init() {
        do {
            container = try ModelContainer(for: Alarm.self, UserStats.self, Achievement.self)
        } catch {
            fatalError("Failed to initialize ModelContainer: \(error)")
        }
        
        // Request notification permissions on launch
        Task {
            await NotificationService.shared.requestAuthorization()
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(container)
                .environmentObject(AlarmManager.shared)
                .environmentObject(QuipEngine.shared)
        }
    }
}
