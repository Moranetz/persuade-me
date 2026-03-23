import SwiftUI

struct BriefingView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        guard let scenario = appState.currentScenario else { return AnyView(EmptyView()) }

        return AnyView(
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("STRATEGIC BRIEF")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(Theme.teal)
                            .tracking(2)

                        Text(scenario.title)
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(.white)

                        Text("Target: \(scenario.character.name) (\(scenario.character.role))")
                            .font(.system(size: 14))
                            .foregroundStyle(Theme.textMuted)
                    }

                    // Tabs
                    HStack(spacing: 0) {
                        ForEach(BriefingTab.allCases, id: \.self) { tab in
                            Button {
                                appState.briefingTab = tab
                            } label: {
                                Text(tab.label)
                                    .font(.system(size: 14, weight: appState.briefingTab == tab ? .semibold : .regular))
                                    .foregroundStyle(appState.briefingTab == tab ? Theme.teal : Theme.textMuted)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(appState.briefingTab == tab ? Theme.teal.opacity(0.1) : Color.clear)
                                    .overlay(alignment: .bottom) {
                                        if appState.briefingTab == tab {
                                            Rectangle()
                                                .fill(Theme.teal)
                                                .frame(height: 2)
                                        }
                                    }
                            }
                        }
                    }
                    .background(Theme.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Tab content
                    Group {
                        switch appState.briefingTab {
                        case .profile:
                            profileTab(scenario)
                        case .approach:
                            approachTab(scenario)
                        case .nlp:
                            nlpTab(scenario)
                        }
                    }

                    // Actions
                    VStack(spacing: 12) {
                        PrimaryButton(title: "I'm ready \u{2014} start recording") {
                            appState.phase = .recording
                        }

                        GhostButton(title: "Back to scenario") {
                            appState.phase = .scenario
                        }
                    }
                    .padding(.top, 8)
                }
                .padding(20)
                .padding(.bottom, 32)
            }
        )
    }

    @ViewBuilder
    private func profileTab(_ scenario: Scenario) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            briefSection("Psychological Profile") {
                Text(scenario.briefing.psychProfile)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
                    .lineSpacing(4)
            }

            briefSection("Power Dynamic") {
                Text(scenario.briefing.powerDynamic)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
                    .lineSpacing(4)
            }

            // Landmines
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 6) {
                    Image(systemName: "nosign")
                        .font(.system(size: 16))
                        .foregroundStyle(Theme.orange)
                    Text("Landmines")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)
                }

                ForEach(scenario.briefing.landmines, id: \.self) { landmine in
                    HStack(alignment: .top, spacing: 8) {
                        Text("\u{00D7}")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundStyle(Theme.orange)
                        Text(landmine)
                            .font(.system(size: 14))
                            .foregroundStyle(Theme.textSecondary)
                    }
                }
            }
            .padding(16)
            .background(Theme.orange.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Theme.orange.opacity(0.2), lineWidth: 1)
            )
        }
    }

    @ViewBuilder
    private func approachTab(_ scenario: Scenario) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            briefSection("Strategy") {
                Text(scenario.briefing.approachStrategy)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
                    .lineSpacing(4)
            }

            briefSection("Opening Moves") {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(Array(scenario.briefing.openingMoves.enumerated()), id: \.offset) { i, move in
                        HStack(alignment: .top, spacing: 12) {
                            Text("\(i + 1)")
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundStyle(Theme.teal)
                                .frame(width: 24, height: 24)
                                .background(Theme.teal.opacity(0.15))
                                .clipShape(Circle())

                            Text(move)
                                .font(.system(size: 14))
                                .foregroundStyle(Theme.textSecondary)
                                .lineSpacing(3)
                        }
                    }
                }
            }

            briefSection("Framing Techniques") {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(scenario.briefing.framingTechniques, id: \.self) { technique in
                        HStack(alignment: .top, spacing: 8) {
                            Text("\u{2192}")
                                .foregroundStyle(Theme.purple)
                            Text(technique)
                                .font(.system(size: 14))
                                .foregroundStyle(Theme.textSecondary)
                        }
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func nlpTab(_ scenario: Scenario) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 10) {
                Text("NLP & Influence Patterns")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)

                Text("These patterns operate below conscious awareness. Use them ethically.")
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.textMuted)
                    .italic()
            }

            ForEach(scenario.briefing.nlpTechniques, id: \.self) { technique in
                HStack(alignment: .top, spacing: 10) {
                    Text("\u{25C8}")
                        .foregroundStyle(Theme.purple)
                    Text(technique)
                        .font(.system(size: 14))
                        .foregroundStyle(Theme.textSecondary)
                        .lineSpacing(3)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.purple.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
    }

    @ViewBuilder
    private func briefSection(_ title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Theme.cardBorder, lineWidth: 1)
        )
    }
}
