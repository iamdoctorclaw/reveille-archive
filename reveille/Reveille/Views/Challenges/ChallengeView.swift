import SwiftUI

struct ChallengeView: View {
    let challengeType: ChallengeType
    
    @EnvironmentObject var alarmManager: AlarmManager
    @EnvironmentObject var quipEngine: QuipEngine
    
    @State private var introQuip = ""
    @State private var showIntro = true
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 8) {
                    Image(systemName: challengeType.iconName)
                        .font(.system(size: 50))
                        .foregroundStyle(.orange)
                    
                    Text(challengeType.rawValue.uppercased())
                        .font(.title2)
                        .fontWeight(.bold)
                        .tracking(2)
                }
                .padding(.top, 60)
                
                // Intro quip
                if showIntro {
                    Text(introQuip)
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.9))
                        .padding(.horizontal, 30)
                        .transition(.opacity)
                }
                
                Spacer()
                
                // Challenge content
                Group {
                    switch challengeType {
                    case .math:
                        MathChallengeView(onComplete: completeChallenge)
                    case .shake:
                        ShakeChallengeView(onComplete: completeChallenge)
                    case .memory:
                        MemoryChallengeView(onComplete: completeChallenge)
                    case .walk:
                        WalkChallengeView(onComplete: completeChallenge)
                    case .none:
                        // Shouldn't happen, but handle gracefully
                        Button("Dismiss") {
                            completeChallenge()
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.orange)
                    }
                }
                
                Spacer()
            }
        }
        .onAppear {
            introQuip = quipEngine.getChallengeIntro(type: challengeType)
            
            // Hide intro after delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                withAnimation {
                    showIntro = false
                }
            }
        }
    }
    
    private func completeChallenge() {
        alarmManager.completeChallenge()
    }
}

// MARK: - Math Challenge

struct MathChallengeView: View {
    let onComplete: () -> Void
    
    @State private var problem = MathProblem.generate()
    @State private var userAnswer = ""
    @State private var isWrong = false
    @State private var wrongCount = 0
    
    var body: some View {
        VStack(spacing: 30) {
            // Problem display
            Text(problem.display)
                .font(.system(size: 60, weight: .light, design: .rounded))
                .foregroundStyle(.white)
            
            // Answer input
            TextField("?", text: $userAnswer)
                .font(.system(size: 48, weight: .medium, design: .rounded))
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
                .foregroundStyle(.white)
                .padding()
                .frame(width: 150)
                .background(isWrong ? Color.red.opacity(0.3) : Color.gray.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .animation(.default, value: isWrong)
            
            // Wrong count hint
            if wrongCount > 2 {
                Text("Hint: The answer is between \(problem.answer - 10) and \(problem.answer + 10)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            // Submit button
            Button {
                checkAnswer()
            } label: {
                Text("Submit")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                    .frame(width: 150, height: 50)
                    .background(Color.orange)
                    .clipShape(Capsule())
            }
        }
    }
    
    private func checkAnswer() {
        guard let answer = Int(userAnswer) else {
            shakeWrong()
            return
        }
        
        if answer == problem.answer {
            onComplete()
        } else {
            shakeWrong()
            wrongCount += 1
        }
    }
    
    private func shakeWrong() {
        isWrong = true
        userAnswer = ""
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            isWrong = false
        }
    }
}

struct MathProblem {
    let a: Int
    let b: Int
    let operation: String
    let answer: Int
    
    var display: String {
        "\(a) \(operation) \(b)"
    }
    
    static func generate() -> MathProblem {
        let ops = ["+", "-", "×"]
        let op = ops.randomElement()!
        
        let a: Int
        let b: Int
        let answer: Int
        
        switch op {
        case "+":
            a = Int.random(in: 10...50)
            b = Int.random(in: 10...50)
            answer = a + b
        case "-":
            a = Int.random(in: 30...99)
            b = Int.random(in: 10...a)
            answer = a - b
        case "×":
            a = Int.random(in: 2...12)
            b = Int.random(in: 2...12)
            answer = a * b
        default:
            a = 1; b = 1; answer = 2
        }
        
        return MathProblem(a: a, b: b, operation: op, answer: answer)
    }
}

// MARK: - Shake Challenge

struct ShakeChallengeView: View {
    let onComplete: () -> Void
    
    @State private var shakeCount = 0
    @State private var targetShakes = 30
    
    var body: some View {
        VStack(spacing: 30) {
            // Progress circle
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.3), lineWidth: 10)
                    .frame(width: 200, height: 200)
                
                Circle()
                    .trim(from: 0, to: CGFloat(shakeCount) / CGFloat(targetShakes))
                    .stroke(Color.orange, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                    .frame(width: 200, height: 200)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeOut, value: shakeCount)
                
                VStack {
                    Text("\(shakeCount)")
                        .font(.system(size: 60, weight: .bold, design: .rounded))
                    Text("/ \(targetShakes)")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
            }
            
            Text("SHAKE YOUR PHONE")
                .font(.headline)
                .tracking(2)
                .foregroundStyle(.orange)
            
            // Instructions
            Text("Move it like you mean it")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .onShake {
            shakeCount += 1
            if shakeCount >= targetShakes {
                onComplete()
            }
        }
    }
}

// Shake detection modifier
extension View {
    func onShake(perform action: @escaping () -> Void) -> some View {
        self.modifier(ShakeDetector(action: action))
    }
}

struct ShakeDetector: ViewModifier {
    let action: () -> Void
    
    func body(content: Content) -> some View {
        content
            .onReceive(NotificationCenter.default.publisher(for: .deviceDidShake)) { _ in
                action()
            }
    }
}

extension Notification.Name {
    static let deviceDidShake = Notification.Name("deviceDidShake")
}

// MARK: - Memory Challenge (Simple pattern match)

struct MemoryChallengeView: View {
    let onComplete: () -> Void
    
    @State private var pattern: [Int] = []
    @State private var userPattern: [Int] = []
    @State private var showingPattern = true
    @State private var currentHighlight: Int? = nil
    
    let gridSize = 4
    
    var body: some View {
        VStack(spacing: 30) {
            Text(showingPattern ? "MEMORIZE" : "REPEAT")
                .font(.headline)
                .tracking(2)
                .foregroundStyle(.orange)
            
            // Grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 2), spacing: 10) {
                ForEach(0..<gridSize, id: \.self) { index in
                    Button {
                        if !showingPattern {
                            tapTile(index)
                        }
                    } label: {
                        RoundedRectangle(cornerRadius: 15)
                            .fill(tileColor(for: index))
                            .frame(height: 100)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(currentHighlight == index ? Color.white : Color.clear, lineWidth: 3)
                            )
                    }
                    .disabled(showingPattern)
                }
            }
            .frame(width: 220)
            
            // Progress
            if !showingPattern {
                Text("\(userPattern.count) / \(pattern.count)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .onAppear {
            generatePattern()
            playPattern()
        }
    }
    
    private let tileColors: [Color] = [.red, .blue, .green, .yellow]
    
    private func tileColor(for index: Int) -> Color {
        tileColors[index].opacity(currentHighlight == index ? 1 : 0.5)
    }
    
    private func generatePattern() {
        pattern = (0..<4).map { _ in Int.random(in: 0..<gridSize) }
    }
    
    private func playPattern() {
        showingPattern = true
        
        for (offset, tile) in pattern.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(offset) * 0.8) {
                currentHighlight = tile
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    currentHighlight = nil
                }
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(pattern.count) * 0.8 + 0.5) {
            showingPattern = false
        }
    }
    
    private func tapTile(_ index: Int) {
        userPattern.append(index)
        currentHighlight = index
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            currentHighlight = nil
        }
        
        // Check if correct so far
        let currentIndex = userPattern.count - 1
        if userPattern[currentIndex] != pattern[currentIndex] {
            // Wrong - reset
            userPattern = []
            playPattern()
            return
        }
        
        // Check if complete
        if userPattern.count == pattern.count {
            onComplete()
        }
    }
}

// MARK: - Walk Challenge (Placeholder - needs CoreMotion)

struct WalkChallengeView: View {
    let onComplete: () -> Void
    
    @State private var steps = 0
    @State private var targetSteps = 20
    
    var body: some View {
        VStack(spacing: 30) {
            // Step counter
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.3), lineWidth: 10)
                    .frame(width: 200, height: 200)
                
                Circle()
                    .trim(from: 0, to: CGFloat(steps) / CGFloat(targetSteps))
                    .stroke(Color.orange, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                    .frame(width: 200, height: 200)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeOut, value: steps)
                
                VStack {
                    Image(systemName: "figure.walk")
                        .font(.system(size: 40))
                        .foregroundStyle(.orange)
                    Text("\(steps) / \(targetSteps)")
                        .font(.title2)
                        .fontWeight(.semibold)
                }
            }
            
            Text("WALK TO DISMISS")
                .font(.headline)
                .tracking(2)
                .foregroundStyle(.orange)
            
            Text("Get moving, recruit")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            // TODO: Implement CoreMotion pedometer
            // For now, simulate with button
            Button("Simulate Step (Dev)") {
                steps += 1
                if steps >= targetSteps {
                    onComplete()
                }
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ChallengeView(challengeType: .math)
        .environmentObject(AlarmManager.shared)
        .environmentObject(QuipEngine.shared)
}
