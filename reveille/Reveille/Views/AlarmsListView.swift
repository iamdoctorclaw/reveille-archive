import SwiftUI
import SwiftData

struct AlarmsListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Alarm.time) private var alarms: [Alarm]
    @EnvironmentObject var alarmManager: AlarmManager
    
    @State private var showAddAlarm = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                Color.black.ignoresSafeArea()
                
                if alarms.isEmpty {
                    emptyState
                } else {
                    alarmsList
                }
            }
            .navigationTitle("REVEILLE")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddAlarm = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.orange)
                    }
                }
            }
            .sheet(isPresented: $showAddAlarm) {
                AddAlarmView()
            }
        }
        .preferredColorScheme(.dark)
    }
    
    private var emptyState: some View {
        VStack(spacing: 20) {
            Image(systemName: "alarm")
                .font(.system(size: 80))
                .foregroundStyle(.gray)
            
            Text("No Alarms Set")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("What, you planning to sleep forever?\nTap + to add an alarm.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            
            Button {
                showAddAlarm = true
            } label: {
                Text("Add Alarm")
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 12)
                    .background(.orange)
                    .clipShape(Capsule())
            }
            .padding(.top, 10)
        }
        .padding()
    }
    
    private var alarmsList: some View {
        List {
            ForEach(alarms) { alarm in
                AlarmRowView(alarm: alarm)
                    .listRowBackground(Color.gray.opacity(0.1))
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            alarmManager.deleteAlarm(alarm, context: modelContext)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }
}

struct AlarmRowView: View {
    @Bindable var alarm: Alarm
    @EnvironmentObject var alarmManager: AlarmManager
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(alarm.timeString)
                    .font(.system(size: 48, weight: .light, design: .rounded))
                    .foregroundStyle(alarm.isEnabled ? .white : .gray)
                
                HStack(spacing: 8) {
                    Text(alarm.label)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    if alarm.challengeType != .none {
                        Image(systemName: alarm.challengeType.iconName)
                            .font(.caption)
                            .foregroundStyle(.orange)
                    }
                }
                
                Text(alarm.repeatDescription)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Toggle("", isOn: Binding(
                get: { alarm.isEnabled },
                set: { _ in alarmManager.toggleAlarm(alarm) }
            ))
            .tint(.orange)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    AlarmsListView()
        .modelContainer(for: Alarm.self, inMemory: true)
        .environmentObject(AlarmManager.shared)
}
