import SwiftUI

struct SlotMachineView: View {
    @Environment(AppState.self) private var appState

    @State private var phase: SlotPhase = .idle
    @State private var displayIndex = 0
    @State private var finalScenario: Scenario?
    @State private var timer: Timer?
    @State private var tickCount = 0
    @State private var speed: TimeInterval = 0.05

    private let totalTicks: Int = 25 + Int.random(in: 0..<10)

    enum SlotPhase {
        case idle, spinning, slowing, landed
    }

    var body: some View {
        VStack(spacing: 28) {
            Spacer()

            Text("Your Mission")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.white)

            Text("Real scenarios. Named characters. Real stakes.")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)

            // Slot window
            let display = (phase == .landed && finalScenario != nil) ? finalScenario! : allScenarios[displayIndex]
            let catColor = Theme.categoryColor(display.category)

            VStack(spacing: 12) {
                Image(systemName: display.category.icon)
                    .font(.system(size: 28))
                    .foregroundStyle(catColor)

                Text(display.category.label)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(catColor)

                Text(display.title)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                DifficultyDots(difficulty: display.difficulty)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 32)
            .padding(.horizontal, 24)
            .background(Theme.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        phase == .landed ? catColor.opacity(0.4) : Theme.cardBorder,
                        lineWidth: phase == .landed ? 2 : 1
                    )
            )
            .shadow(color: phase == .landed ? catColor.opacity(0.2) : .clear, radius: 16)
            .scaleEffect(phase == .landed ? 1.02 : 1.0)
            .animation(.spring(response: 0.4), value: phase == .landed)
            .padding(.horizontal, 32)

            if phase == .idle {
                PrimaryButton(title: "Deal me a scenario") {
                    startSpin()
                }
                .padding(.horizontal, 32)
            } else if phase == .spinning || phase == .slowing {
                Text("Shuffling situations...")
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.textMuted)
            }

            Spacer()
        }
    }

    private func startSpin() {
        let target = getRandomScenario()
        finalScenario = target
        phase = .spinning
        speed = 0.05
        tickCount = 0

        scheduleTick()
    }

    private func scheduleTick() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: speed, repeats: false) { [self] _ in
            tickCount += 1
            displayIndex = (displayIndex + 1) % allScenarios.count

            if tickCount > Int(Double(totalTicks) * 0.6) {
                speed = min(0.4, speed * 1.12)
                phase = .slowing
            }

            if tickCount >= totalTicks {
                if let target = finalScenario, let idx = allScenarios.firstIndex(where: { $0.id == target.id }) {
                    displayIndex = idx
                }
                phase = .landed
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                    if let target = finalScenario {
                        appState.selectScenario(target)
                    }
                }
                return
            }

            scheduleTick()
        }
    }
}
