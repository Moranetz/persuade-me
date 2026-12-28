import SwiftUI

struct ScenarioView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        guard let scenario = appState.currentScenario else { return AnyView(EmptyView()) }

        return AnyView(
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    HStack {
                        CategoryBadge(category: scenario.category)
                        Spacer()
                        DifficultyDots(difficulty: scenario.difficulty)
                    }

                    // Title
                    Text(scenario.title)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.white)

                    // Situation
                    Text(scenario.situation)
                        .font(.system(size: 16))
                        .foregroundStyle(Theme.textSecondary)
                        .lineSpacing(4)

                    // Info cards
                    InfoCard(label: "Your Objective", systemImage: "target") {
                        Text(scenario.objective)
                            .font(.system(size: 15))
                            .foregroundStyle(.white)
                    }

                    InfoCard(label: "Stakes", systemImage: "bolt.fill") {
                        Text(scenario.stakes)
                            .font(.system(size: 15))
                            .foregroundStyle(.white)
                    }

                    // Character card
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            CharacterPortrait(character: scenario.character, categoryColor: Theme.categoryColor(scenario.category))
                            VStack(alignment: .leading, spacing: 2) {
                                Text(scenario.character.name)
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundStyle(.white)
                                Text("\(scenario.character.role), \(scenario.character.age)")
                                    .font(.system(size: 13))
                                    .foregroundStyle(Theme.textMuted)
                            }
                        }

                        Text(scenario.character.personality)
                            .font(.system(size: 14))
                            .foregroundStyle(Theme.textSecondary)
                            .lineSpacing(3)

                        VStack(alignment: .leading, spacing: 6) {
                            characterDetail("Mood", scenario.character.currentMood)
                            characterDetail("Values", scenario.character.values.joined(separator: " \u{00B7} "))
                            characterDetail("Fears", scenario.character.fears.joined(separator: " \u{00B7} "))
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(Theme.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Theme.teal.opacity(0.15), lineWidth: 1)
                    )

                    InfoCard(label: "Setting", systemImage: "mappin") {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(scenario.setting)
                                .font(.system(size: 15))
                                .foregroundStyle(.white)
                            Text(scenario.timeContext)
                                .font(.system(size: 13))
                                .foregroundStyle(Theme.textMuted)
                        }
                    }

                    // Insider tip
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 4) {
                            Image(systemName: "key.fill")
                                .font(.system(size: 11))
                            Text("Insider Tip")
                        }
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(Theme.gold)
                            .textCase(.uppercase)
                        Text(scenario.insiderTip)
                            .font(.system(size: 15))
                            .foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(Theme.gold.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Theme.gold.opacity(0.2), lineWidth: 1)
                    )

                    if let error = appState.error {
                        Text(error)
                            .font(.system(size: 14))
                            .foregroundStyle(Theme.orange)
                            .padding(12)
                            .background(Theme.orange.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        if appState.transcript.count >= 10 {
                            Button("Send the same speech again") {
                                Task { await appState.review(appState.transcript) }
                            }
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(Theme.gold)
                            .frame(minHeight: 44)
                        }
                        if error.contains("Settings") {
                            Button("Open Settings") { appState.showSettings = true }
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(Theme.gold)
                                .frame(minHeight: 44)
                        }
                    }

                    // Actions
                    VStack(spacing: 12) {
                        PrimaryButton(title: "Read the Strategic Brief \u{2192}") {
                            appState.briefingTab = .profile
                            appState.phase = .briefing
                        }

                        GhostButton(title: "Different scenario") {
                            appState.startNewScenario()
                        }
                    }
                }
                .padding(20)
                .padding(.bottom, 32)
            }
        )
    }

    private func characterDetail(_ label: String, _ value: String) -> some View {
        HStack(alignment: .top, spacing: 4) {
            Text("\(label):")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.textMuted)
            Text(value)
                .font(.system(size: 13))
                .foregroundStyle(Theme.textSecondary)
        }
    }
}
