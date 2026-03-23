import SwiftUI

struct LandingView: View {
    @Environment(AppState.self) private var appState
    @State private var logoScale: CGFloat = 0.8
    @State private var logoOpacity: CGFloat = 0
    @State private var contentOpacity: CGFloat = 0

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            // Logo
            ZStack {
                // Outer hex
                HexagonShape()
                    .stroke(Theme.teal, lineWidth: 1.5)
                    .fill(Theme.teal.opacity(0.04))
                    .frame(width: 56, height: 56)

                // Inner hex
                HexagonShape()
                    .stroke(Theme.teal, lineWidth: 1.5)
                    .fill(Theme.teal.opacity(0.08))
                    .frame(width: 28, height: 28)

                // Center dot
                Circle()
                    .fill(Theme.teal)
                    .frame(width: 6, height: 6)
            }
            .scaleEffect(logoScale)
            .opacity(logoOpacity)

            VStack(spacing: 12) {
                Text("Persuade Me")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.white)

                Text("Real scenarios. Named characters.\nPsychological profiles.\nPractice the influence skills that actually matter.")
                    .font(.system(size: 16))
                    .foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
            }
            .opacity(contentOpacity)

            VStack(spacing: 16) {
                PrimaryButton(title: "Start Training") {
                    appState.phase = .generating
                }

                Text("No signup  \u{00B7}  No login  \u{00B7}  Real skills")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textMuted)
            }
            .opacity(contentOpacity)
            .padding(.horizontal, 32)

            // Settings button
            Button {
                appState.showSettings = true
            } label: {
                Image(systemName: "gearshape")
                    .font(.system(size: 16))
                    .foregroundStyle(Theme.textMuted)
            }
            .opacity(contentOpacity)

            Spacer()
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                logoScale = 1.0
                logoOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.8).delay(0.3)) {
                contentOpacity = 1.0
            }
        }
    }
}

// MARK: - Hexagon Shape

struct HexagonShape: Shape {
    func path(in rect: CGRect) -> Path {
        let cx = rect.midX
        let cy = rect.midY
        let r = min(rect.width, rect.height) / 2
        var path = Path()
        for i in 0..<6 {
            let angle = CGFloat(i) * .pi / 3 - .pi / 2
            let x = cx + r * cos(angle)
            let y = cy + r * sin(angle)
            if i == 0 { path.move(to: CGPoint(x: x, y: y)) }
            else { path.addLine(to: CGPoint(x: x, y: y)) }
        }
        path.closeSubpath()
        return path
    }
}
