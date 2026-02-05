import SwiftUI
import SwiftData

struct ContentView: View {
    @EnvironmentObject var alarmManager: AlarmManager
    @State private var selectedTab: Int = 0
    
    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                AlarmsListView()
                    .tabItem {
                        Label("Alarms", systemImage: "alarm.fill")
                    }
                    .tag(0)
                
                StatsView()
                    .tabItem {
                        Label("Stats", systemImage: "chart.bar.fill")
                    }
                    .tag(1)
                
                SettingsView()
                    .tabItem {
                        Label("Settings", systemImage: "gear")
                    }
                    .tag(2)
            }
            .tint(.orange)
            
            // Alarm overlay when ringing
            if alarmManager.isAlarmRinging {
                AlarmRingingView()
                    .transition(.opacity)
            }
            
            // Challenge overlay
            if alarmManager.showChallenge, let alarm = alarmManager.activeAlarm {
                ChallengeView(challengeType: alarm.challengeType)
                    .transition(.opacity)
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AlarmManager.shared)
        .environmentObject(QuipEngine.shared)
}
