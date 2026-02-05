import SwiftUI

struct SettingsView: View {
    @AppStorage("personalityLevel") private var personalityLevel = 2
    @AppStorage("snoozeDuration") private var snoozeDuration = 9
    @AppStorage("use24HourTime") private var use24HourTime = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                List {
                    // Personality Section
                    Section {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("Personality Level")
                                Spacer()
                                Text(personalityLevelName)
                                    .foregroundStyle(.orange)
                            }
                            
                            Slider(
                                value: Binding(
                                    get: { Double(personalityLevel) },
                                    set: { personalityLevel = Int($0) }
                                ),
                                in: 1...4,
                                step: 1
                            )
                            .tint(.orange)
                            
                            Text(personalityDescription)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 8)
                    } header: {
                        Text("Personality")
                    } footer: {
                        Text("How savage do you want the Sergeant to be?")
                    }
                    .listRowBackground(Color.gray.opacity(0.1))
                    
                    // Alarm Section
                    Section {
                        Picker("Snooze Duration", selection: $snoozeDuration) {
                            Text("5 minutes").tag(5)
                            Text("9 minutes").tag(9)
                            Text("10 minutes").tag(10)
                            Text("15 minutes").tag(15)
                        }
                        
                        Toggle("24-Hour Time", isOn: $use24HourTime)
                            .tint(.orange)
                    } header: {
                        Text("Alarm Settings")
                    }
                    .listRowBackground(Color.gray.opacity(0.1))
                    
                    // Premium Section
                    Section {
                        Button {
                            // TODO: Show premium upgrade
                        } label: {
                            HStack {
                                Image(systemName: "star.fill")
                                    .foregroundStyle(.yellow)
                                Text("Upgrade to Premium")
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        Button {
                            // TODO: Restore purchases
                        } label: {
                            Text("Restore Purchases")
                        }
                    } header: {
                        Text("Premium")
                    } footer: {
                        Text("Unlock all personalities, challenges, and remove ads.")
                    }
                    .listRowBackground(Color.gray.opacity(0.1))
                    
                    // About Section
                    Section {
                        HStack {
                            Text("Version")
                            Spacer()
                            Text("1.0.0")
                                .foregroundStyle(.secondary)
                        }
                        
                        Link(destination: URL(string: "https://reveille.app/privacy")!) {
                            HStack {
                                Text("Privacy Policy")
                                Spacer()
                                Image(systemName: "arrow.up.right")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        Link(destination: URL(string: "https://reveille.app/terms")!) {
                            HStack {
                                Text("Terms of Service")
                                Spacer()
                                Image(systemName: "arrow.up.right")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        Button {
                            // TODO: Rate app
                        } label: {
                            HStack {
                                Text("Rate REVEILLE")
                                Spacer()
                                Image(systemName: "star")
                                    .foregroundStyle(.orange)
                            }
                        }
                    } header: {
                        Text("About")
                    }
                    .listRowBackground(Color.gray.opacity(0.1))
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
        }
        .preferredColorScheme(.dark)
    }
    
    private var personalityLevelName: String {
        switch personalityLevel {
        case 1: return "Gentle"
        case 2: return "Moderate"
        case 3: return "Savage"
        case 4: return "Unhinged"
        default: return "Moderate"
        }
    }
    
    private var personalityDescription: String {
        switch personalityLevel {
        case 1: return "Encouraging with light teasing. The friendly version."
        case 2: return "Standard snark and mild roasts. The default experience."
        case 3: return "No mercy. Brutal honesty. You asked for it."
        case 4: return "Chaotic. Absurdist. Possibly concerning. Maximum chaos."
        default: return "Standard snark and mild roasts."
        }
    }
}

#Preview {
    SettingsView()
}
