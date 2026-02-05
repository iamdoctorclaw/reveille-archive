import SwiftUI
import SwiftData

struct StatsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var statsArray: [UserStats]
    @EnvironmentObject var quipEngine: QuipEngine
    
    private var stats: UserStats {
        if let existing = statsArray.first {
            return existing
        }
        let newStats = UserStats()
        modelContext.insert(newStats)
        return newStats
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 25) {
                        // Discipline Score Card
                        disciplineCard
                        
                        // Quick Stats
                        statsGrid
                        
                        // Streak
                        streakCard
                        
                        // Commentary
                        commentaryCard
                        
                        // Achievements
                        achievementsSection
                    }
                    .padding()
                }
            }
            .navigationTitle("Stats")
            .navigationBarTitleDisplayMode(.large)
        }
        .preferredColorScheme(.dark)
    }
    
    private var disciplineCard: some View {
        VStack(spacing: 12) {
            Text("DISCIPLINE SCORE")
                .font(.caption)
                .tracking(2)
                .foregroundStyle(.secondary)
            
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.3), lineWidth: 15)
                    .frame(width: 150, height: 150)
                
                Circle()
                    .trim(from: 0, to: CGFloat(stats.disciplineScore) / 100)
                    .stroke(
                        scoreColor,
                        style: StrokeStyle(lineWidth: 15, lineCap: .round)
                    )
                    .frame(width: 150, height: 150)
                    .rotationEffect(.degrees(-90))
                
                VStack(spacing: 4) {
                    Text("\(stats.disciplineScore)")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                    Text("/ 100")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            Text(stats.rank)
                .font(.headline)
                .foregroundStyle(scoreColor)
        }
        .padding(.vertical, 20)
        .frame(maxWidth: .infinity)
        .background(Color.gray.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    
    private var scoreColor: Color {
        switch stats.disciplineScore {
        case 0..<30: return .red
        case 30..<60: return .yellow
        case 60..<80: return .green
        default: return .orange
        }
    }
    
    private var statsGrid: some View {
        LazyVGrid(columns: [
            GridItem(.flexible()),
            GridItem(.flexible())
        ], spacing: 15) {
            StatCard(
                title: "Wake-Ups",
                value: "\(stats.totalWakeUps)",
                icon: "sunrise.fill",
                color: .orange
            )
            
            StatCard(
                title: "First Alarm %",
                value: String(format: "%.0f%%", stats.firstAlarmRate),
                icon: "bolt.fill",
                color: .green
            )
            
            StatCard(
                title: "Total Snoozes",
                value: "\(stats.totalSnoozes)",
                icon: "moon.zzz.fill",
                color: .purple
            )
            
            StatCard(
                title: "Challenges",
                value: "\(stats.challengesCompleted)",
                icon: "brain.head.profile",
                color: .blue
            )
        }
    }
    
    private var streakCard: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("CURRENT STREAK")
                    .font(.caption)
                    .tracking(1)
                    .foregroundStyle(.secondary)
                
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text("\(stats.currentStreak)")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                    Text("days")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("BEST")
                    .font(.caption)
                    .tracking(1)
                    .foregroundStyle(.secondary)
                
                Text("\(stats.longestStreak)")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.orange)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }
    
    private var commentaryCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "quote.opening")
                    .foregroundStyle(.orange)
                Spacer()
            }
            
            Text(quipEngine.getStatsCommentary(stats: stats))
                .font(.body)
                .italic()
                .foregroundStyle(.white.opacity(0.9))
            
            HStack {
                Spacer()
                Text("— The Sergeant")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }
    
    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("ACHIEVEMENTS")
                .font(.caption)
                .tracking(2)
                .foregroundStyle(.secondary)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 15) {
                ForEach(Achievement.defaults, id: \.id) { achievement in
                    AchievementBadge(
                        name: achievement.name,
                        icon: achievement.icon,
                        isUnlocked: false // TODO: Query actual achievement state
                    )
                }
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)
            
            Text(value)
                .font(.title)
                .fontWeight(.bold)
            
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }
}

struct AchievementBadge: View {
    let name: String
    let icon: String
    let isUnlocked: Bool
    
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(isUnlocked ? .orange : .gray)
            
            Text(name)
                .font(.caption2)
                .foregroundStyle(isUnlocked ? .white : .gray)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(height: 80)
        .frame(maxWidth: .infinity)
        .padding(8)
        .background(Color.gray.opacity(isUnlocked ? 0.2 : 0.1))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .opacity(isUnlocked ? 1 : 0.5)
    }
}

#Preview {
    StatsView()
        .modelContainer(for: UserStats.self, inMemory: true)
        .environmentObject(QuipEngine.shared)
}
