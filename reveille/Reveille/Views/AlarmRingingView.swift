import SwiftUI

struct AlarmRingingView: View {
    @EnvironmentObject var alarmManager: AlarmManager
    @EnvironmentObject var quipEngine: QuipEngine
    
    @State private var pulseAnimation = false
    @State private var showingQuip = false
    @State private var currentQuip = ""
    
    var body: some View {
        ZStack {
            // Background
            Color.black.ignoresSafeArea()
            
            // Pulsing gradient
            RadialGradient(
                colors: [.orange.opacity(0.3), .clear],
                center: .center,
                startRadius: pulseAnimation ? 100 : 150,
                endRadius: pulseAnimation ? 300 : 400
            )
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: pulseAnimation)
            
            VStack(spacing: 40) {
                Spacer()
                
                // Time
                Text(currentTimeString)
                    .font(.system(size: 80, weight: .thin, design: .rounded))
                    .foregroundStyle(.white)
                
                // Alarm label
                if let alarm = alarmManager.activeAlarm {
                    Text(alarm.label.uppercased())
                        .font(.title3)
                        .fontWeight(.semibold)
                        .tracking(3)
                        .foregroundStyle(.orange)
                }
                
                // Quip
                if showingQuip {
                    Text(currentQuip)
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.9))
                        .padding(.horizontal, 30)
                        .transition(.opacity)
                }
                
                Spacer()
                
                // Snooze count warning
                if alarmManager.currentSnoozeCount > 0 {
                    Text("Snoozes today: \(alarmManager.currentSnoozeCount)")
                        .font(.caption)
                        .foregroundStyle(.red)
                        .padding(.vertical, 8)
                        .padding(.horizontal, 16)
                        .background(.red.opacity(0.2))
                        .clipShape(Capsule())
                }
                
                // Buttons
                HStack(spacing: 50) {
                    // Snooze button
                    Button {
                        Task {
                            await snooze()
                        }
                    } label: {
                        VStack(spacing: 8) {
                            Image(systemName: "moon.zzz.fill")
                                .font(.system(size: 30))
                            Text("Snooze")
                                .font(.caption)
                        }
                        .foregroundStyle(.white)
                        .frame(width: 100, height: 100)
                        .background(Color.gray.opacity(0.3))
                        .clipShape(Circle())
                    }
                    
                    // Dismiss / Challenge button
                    Button {
                        handleDismiss()
                    } label: {
                        VStack(spacing: 8) {
                            Image(systemName: "sunrise.fill")
                                .font(.system(size: 30))
                            Text(dismissButtonText)
                                .font(.caption)
                        }
                        .foregroundStyle(.black)
                        .frame(width: 100, height: 100)
                        .background(Color.orange)
                        .clipShape(Circle())
                    }
                }
                .padding(.bottom, 60)
            }
        }
        .onAppear {
            pulseAnimation = true
            loadInitialQuip()
        }
    }
    
    private var currentTimeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: Date())
    }
    
    private var dismissButtonText: String {
        if let alarm = alarmManager.activeAlarm, alarm.challengeType != .none {
            return "Challenge"
        }
        return "I'm Up"
    }
    
    private func loadInitialQuip() {
        // Show appropriate quip based on state
        let hour = Calendar.current.component(.hour, from: Date())
        currentQuip = Quips.timeBasedGreeting(hour: hour)
        
        withAnimation(.easeIn(duration: 0.5).delay(0.5)) {
            showingQuip = true
        }
    }
    
    private func snooze() async {
        // Update quip before dismissing
        currentQuip = Quips.snoozeRoast(count: alarmManager.currentSnoozeCount + 1)
        
        // Brief pause to show roast
        try? await Task.sleep(nanoseconds: 1_500_000_000)
        
        await alarmManager.snooze()
    }
    
    private func handleDismiss() {
        if let alarm = alarmManager.activeAlarm, alarm.challengeType != .none {
            alarmManager.startChallenge()
        } else {
            alarmManager.dismissAlarm(snoozed: false)
        }
    }
}

#Preview {
    AlarmRingingView()
        .environmentObject(AlarmManager.shared)
        .environmentObject(QuipEngine.shared)
}
