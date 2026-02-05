import SwiftUI
import SwiftData

struct AddAlarmView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var alarmManager: AlarmManager
    
    @State private var selectedTime = Date()
    @State private var label = "Alarm"
    @State private var selectedDays: Set<Int> = []
    @State private var challengeType: ChallengeType = .math
    
    private let days = ["S", "M", "T", "W", "T", "F", "S"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 30) {
                        // Time Picker
                        DatePicker("", selection: $selectedTime, displayedComponents: .hourAndMinute)
                            .datePickerStyle(.wheel)
                            .labelsHidden()
                            .colorScheme(.dark)
                        
                        // Label
                        VStack(alignment: .leading, spacing: 8) {
                            Text("LABEL")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .tracking(1)
                            
                            TextField("Alarm", text: $label)
                                .textFieldStyle(.plain)
                                .padding()
                                .background(Color.gray.opacity(0.2))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                        .padding(.horizontal)
                        
                        // Repeat Days
                        VStack(alignment: .leading, spacing: 8) {
                            Text("REPEAT")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .tracking(1)
                            
                            HStack(spacing: 8) {
                                ForEach(0..<7, id: \.self) { index in
                                    Button {
                                        if selectedDays.contains(index) {
                                            selectedDays.remove(index)
                                        } else {
                                            selectedDays.insert(index)
                                        }
                                    } label: {
                                        Text(days[index])
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                            .frame(width: 40, height: 40)
                                            .background(selectedDays.contains(index) ? Color.orange : Color.gray.opacity(0.2))
                                            .foregroundStyle(selectedDays.contains(index) ? .black : .white)
                                            .clipShape(Circle())
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                        
                        // Challenge Type
                        VStack(alignment: .leading, spacing: 8) {
                            Text("WAKE-UP CHALLENGE")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .tracking(1)
                            
                            VStack(spacing: 0) {
                                ForEach(ChallengeType.allCases, id: \.self) { type in
                                    Button {
                                        challengeType = type
                                    } label: {
                                        HStack {
                                            Image(systemName: type.iconName)
                                                .frame(width: 24)
                                                .foregroundStyle(.orange)
                                            
                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(type.rawValue)
                                                    .foregroundStyle(.white)
                                                Text(type.description)
                                                    .font(.caption)
                                                    .foregroundStyle(.secondary)
                                            }
                                            
                                            Spacer()
                                            
                                            if challengeType == type {
                                                Image(systemName: "checkmark.circle.fill")
                                                    .foregroundStyle(.orange)
                                            }
                                        }
                                        .padding()
                                        .background(challengeType == type ? Color.orange.opacity(0.1) : Color.clear)
                                    }
                                    
                                    if type != ChallengeType.allCases.last {
                                        Divider()
                                    }
                                }
                            }
                            .background(Color.gray.opacity(0.2))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                        .padding(.horizontal)
                        
                        Spacer(minLength: 50)
                    }
                }
            }
            .navigationTitle("New Alarm")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundStyle(.orange)
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        saveAlarm()
                    }
                    .fontWeight(.semibold)
                    .foregroundStyle(.orange)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
    
    private func saveAlarm() {
        _ = alarmManager.createAlarm(
            time: selectedTime,
            label: label,
            repeatDays: Array(selectedDays).sorted(),
            challengeType: challengeType,
            context: modelContext
        )
        dismiss()
    }
}

#Preview {
    AddAlarmView()
        .modelContainer(for: Alarm.self, inMemory: true)
        .environmentObject(AlarmManager.shared)
}
