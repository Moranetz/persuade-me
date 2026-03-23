import SwiftUI

// MARK: - Primary Button

struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    var disabled: Bool = false

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    LinearGradient(
                        colors: [Theme.teal, Theme.teal.opacity(0.8)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .shadow(color: Theme.teal.opacity(0.3), radius: 12, y: 4)
        }
        .disabled(disabled)
        .opacity(disabled ? 0.5 : 1)
    }
}

// MARK: - Ghost Button

struct GhostButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(Theme.textSecondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.white.opacity(0.04))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                )
        }
    }
}

// MARK: - Info Card

struct InfoCard<Content: View>: View {
    let label: String
    var systemImage: String? = nil
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(Theme.teal)
                }
                Text(label)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Theme.teal)
                    .textCase(.uppercase)
                    .tracking(0.5)
            }
            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Theme.cardBorder, lineWidth: 1)
        )
    }
}

// MARK: - Score Ring (Core Graphics)

struct ScoreRingView: View {
    let score: Int
    let size: CGFloat

    @State private var animatedProgress: CGFloat = 0

    private var color: Color { Theme.scoreColor(score) }

    var body: some View {
        ZStack {
            // Background track
            Circle()
                .stroke(Color.white.opacity(0.06), lineWidth: 7)

            // Score arc
            Circle()
                .trim(from: 0, to: animatedProgress)
                .stroke(
                    color,
                    style: StrokeStyle(lineWidth: 7, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .shadow(color: color.opacity(0.4), radius: 8)

            // Score text
            Text("\(score)")
                .font(.system(size: size * 0.3, weight: .bold, design: .rounded))
                .foregroundStyle(color)
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(.easeOut(duration: 2.0)) {
                animatedProgress = CGFloat(score) / 100.0
            }
        }
    }
}

// MARK: - Difficulty Dots

struct DifficultyDots: View {
    let difficulty: Int

    var body: some View {
        HStack(spacing: 3) {
            ForEach(1...3, id: \.self) { i in
                Circle()
                    .fill(i <= difficulty ? Theme.teal : Color.white.opacity(0.15))
                    .frame(width: 8, height: 8)
            }
            Text(difficultyLabel)
                .font(.system(size: 12))
                .foregroundStyle(Theme.textMuted)
                .padding(.leading, 4)
        }
    }

    private var difficultyLabel: String {
        switch difficulty {
        case 1: return "Approachable"
        case 2: return "Guarded"
        case 3: return "Hostile"
        default: return ""
        }
    }
}

// MARK: - Category Badge

struct CategoryBadge: View {
    let category: ScenarioCategory

    var body: some View {
        let color = Theme.categoryColor(category)
        HStack(spacing: 6) {
            Image(systemName: category.icon)
                .font(.system(size: 12))
            Text(category.label)
                .font(.system(size: 12, weight: .semibold))
        }
        .foregroundStyle(color)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(color.opacity(0.1))
        .clipShape(Capsule())
        .overlay(Capsule().stroke(color.opacity(0.25), lineWidth: 1))
    }
}

// MARK: - Waveform View (Core Graphics via Canvas)

struct WaveformView: View {
    let levels: [CGFloat]

    var body: some View {
        Canvas { context, size in
            let barCount = levels.count
            let spacing: CGFloat = 3
            let totalSpacing = spacing * CGFloat(barCount - 1)
            let barWidth = (size.width - totalSpacing) / CGFloat(barCount)
            let midY = size.height / 2

            for i in 0..<barCount {
                let level = levels[i]
                let barHeight = max(4, level * size.height * 0.8)
                let x = CGFloat(i) * (barWidth + spacing)
                let rect = CGRect(
                    x: x,
                    y: midY - barHeight / 2,
                    width: barWidth,
                    height: barHeight
                )

                let color: Color
                if level > 0.4 {
                    color = Theme.teal
                } else if level > 0.15 {
                    color = Theme.teal.opacity(0.5)
                } else {
                    color = Theme.teal.opacity(0.2)
                }

                context.fill(
                    Path(roundedRect: rect, cornerRadius: barWidth / 2),
                    with: .color(color)
                )
            }
        }
        .frame(height: 80)
    }
}

// MARK: - Avatar Circle

struct AvatarCircle: View {
    let initial: String
    var size: CGFloat = 40

    var body: some View {
        ZStack {
            Circle()
                .fill(Theme.teal.opacity(0.15))
            Circle()
                .stroke(Theme.teal.opacity(0.3), lineWidth: 1.5)
            Text(initial)
                .font(.system(size: size * 0.4, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.teal)
        }
        .frame(width: size, height: size)
    }
}

// MARK: - Particle Burst (Core Graphics + CADisplayLink)

struct ParticleBurstView: UIViewRepresentable {
    let active: Bool
    let success: Bool

    func makeUIView(context: Context) -> ParticleBurstUIView {
        ParticleBurstUIView()
    }

    func updateUIView(_ uiView: ParticleBurstUIView, context: Context) {
        if active {
            uiView.emit(success: success)
        }
    }
}

final class ParticleBurstUIView: UIView {
    private var particles: [(x: CGFloat, y: CGFloat, vx: CGFloat, vy: CGFloat, life: CGFloat, color: UIColor, size: CGFloat)] = []
    private var displayLink: CADisplayLink?

    override init(frame: CGRect) {
        super.init(frame: frame)
        isOpaque = false
        backgroundColor = .clear
        isUserInteractionEnabled = false
    }

    required init?(coder: NSCoder) { fatalError() }

    func emit(success: Bool) {
        guard particles.isEmpty else { return }

        let successColors: [UIColor] = [
            UIColor(red: 0.133, green: 0.82, blue: 0.933, alpha: 1),   // teal
            UIColor(red: 0.655, green: 0.545, blue: 0.98, alpha: 1),   // purple
            UIColor(red: 0.969, green: 0.788, blue: 0.282, alpha: 1),  // gold
            UIColor(red: 0.204, green: 0.827, blue: 0.6, alpha: 1),    // green
            .white,
            UIColor(red: 0.957, green: 0.447, blue: 0.714, alpha: 1),  // pink
        ]
        let failColors: [UIColor] = [
            UIColor(red: 1, green: 0.42, blue: 0.208, alpha: 1),       // orange
            UIColor(red: 0.969, green: 0.788, blue: 0.282, alpha: 1),  // gold
            UIColor(red: 0.655, green: 0.545, blue: 0.98, alpha: 1),   // purple
            .white,
        ]

        let colors = success ? successColors : failColors
        let cx = bounds.width / 2
        let cy = bounds.height * 0.35
        let count = success ? 60 : 30

        for i in 0..<count {
            let angle = (CGFloat.pi * 2 * CGFloat(i)) / CGFloat(count) + CGFloat.random(in: 0...0.3)
            let speed = 2 + CGFloat.random(in: 0...(success ? 6 : 3))
            particles.append((
                x: cx, y: cy,
                vx: cos(angle) * speed,
                vy: sin(angle) * speed - (success ? 3 : 1),
                life: 1.0 + CGFloat.random(in: 0...0.8),
                color: colors.randomElement()!,
                size: 2 + CGFloat.random(in: 0...(success ? 5 : 3))
            ))
        }

        displayLink = CADisplayLink(target: self, selector: #selector(tick))
        displayLink?.add(to: .main, forMode: .common)
    }

    @objc private func tick() {
        particles = particles.compactMap { p in
            var p = p
            p.x += p.vx
            p.y += p.vy
            p.vy += 0.06
            p.life -= 0.012
            return p.life > 0 ? p : nil
        }
        setNeedsDisplay()
        if particles.isEmpty {
            displayLink?.invalidate()
            displayLink = nil
        }
    }

    override func draw(_ rect: CGRect) {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        ctx.clear(rect)
        for p in particles {
            ctx.setAlpha(max(0, p.life))
            ctx.setFillColor(p.color.cgColor)
            let sz = p.size * max(0.2, p.life)
            ctx.fillEllipse(in: CGRect(x: p.x - sz/2, y: p.y - sz/2, width: sz, height: sz))
        }
    }
}
