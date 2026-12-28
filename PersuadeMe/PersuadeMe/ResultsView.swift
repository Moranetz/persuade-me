import SwiftUI

struct ResultsView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        guard let analysis = appState.analysis,
              let scenario = appState.currentScenario else {
            return AnyView(EmptyView())
        }

        return AnyView(
            ZStack {
                // Particle burst overlay
                if appState.showBurst {
                    ParticleBurstView(active: true, success: analysis.persuasion_succeeded)
                        .ignoresSafeArea()
                        .allowsHitTesting(false)
                }

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Character reaction
                        if appState.revealStep >= 1 {
                            characterReactionSection(analysis: analysis, scenario: scenario)
                                .transition(.opacity.combined(with: .move(edge: .bottom)))
                        }

                        // Score section
                        if appState.revealStep >= 2 {
                            scoreSection(analysis: analysis)
                                .transition(.opacity.combined(with: .move(edge: .bottom)))
                        }

                        // Checklist section
                        if appState.revealStep >= 3 {
                            checklistSection(analysis: analysis, scenario: scenario)
                                .transition(.opacity.combined(with: .move(edge: .bottom)))
                        }

                        // Moments, NLP, Rewrite
                        if appState.revealStep >= 4 {
                            momentsSection(analysis: analysis)
                            nlpSection(analysis: analysis)
                            rewriteSection(analysis: analysis)
                            powerMoveSection(analysis: analysis)
                            insightsSection(analysis: analysis)
                            transcriptSection()
                            actionsSection(scenario: scenario)
                        }
                    }
                    .padding(20)
                    .padding(.bottom, 40)
                }
            }
            .animation(.easeOut(duration: 0.5), value: appState.revealStep)
        )
    }

    // MARK: - Character Reaction

    @ViewBuilder
    private func characterReactionSection(analysis: AnalysisResult, scenario: Scenario) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top, spacing: 12) {
                CharacterPortrait(character: scenario.character, categoryColor: Theme.categoryColor(scenario.category))

                VStack(alignment: .leading, spacing: 4) {
                    Text(scenario.character.name)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)
                    Text(analysis.character_reaction)
                        .font(.system(size: 15))
                        .foregroundStyle(Theme.textSecondary)
                        .lineSpacing(4)
                        .italic()
                }
            }
            .padding(16)
            .background(Theme.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Theme.cardBorder, lineWidth: 1)
            )

            // Verdict
            HStack(spacing: 8) {
                if analysis.persuasion_succeeded {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(Theme.green)
                    Text("They'd be moved")
                        .foregroundStyle(Theme.green)
                } else {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(Theme.orange)
                    Text("Not quite \u{2014} they'd resist")
                        .foregroundStyle(Theme.orange)
                }
            }
            .font(.system(size: 16, weight: .semibold))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                (analysis.persuasion_succeeded ? Theme.green : Theme.orange).opacity(0.08)
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    // MARK: - Score

    @ViewBuilder
    private func scoreSection(analysis: AnalysisResult) -> some View {
        HStack(alignment: .top, spacing: 20) {
            ScoreRingView(score: analysis.overall_score, size: 140)

            VStack(alignment: .leading, spacing: 12) {
                // Speaker profile
                Text(analysis.speaker_profile.label)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(Theme.purple)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Theme.purple.opacity(0.12))
                    .clipShape(Capsule())

                Text(analysis.speaker_profile.explanation)
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)

                // Rapport bar
                VStack(alignment: .leading, spacing: 6) {
                    Text("Rapport: \(analysis.rapport_score)/100")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Theme.textMuted)

                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.white.opacity(0.06))
                                .frame(height: 6)
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Theme.teal)
                                .frame(width: geo.size.width * CGFloat(analysis.rapport_score) / 100, height: 6)
                        }
                    }
                    .frame(height: 6)

                    Text(analysis.rapport_notes)
                        .font(.system(size: 12))
                        .foregroundStyle(Theme.textMuted)
                }
            }
        }
        .padding(16)
        .background(Theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Theme.cardBorder, lineWidth: 1)
        )
    }

    // MARK: - Checklist

    @ViewBuilder
    private func checklistSection(analysis: AnalysisResult, scenario: Scenario) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Scenario Checklist")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
                Text("\(analysis.checklist.filter(\.hit).count)/\(analysis.checklist.count)")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.teal)
            }

            Text("Ranked by importance to this specific scenario")
                .font(.system(size: 13))
                .foregroundStyle(Theme.textMuted)

            ForEach(Array(analysis.checklist.enumerated()), id: \.element.id) { index, item in
                checklistRow(item: item, scenario: scenario, delay: Double(index) * 0.08)
            }
        }
    }

    @ViewBuilder
    private func checklistRow(item: ChecklistItem, scenario: Scenario, delay: Double) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Text("#\(item.rank)")
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.textMuted)
                .frame(width: 28)

            ZStack {
                Circle()
                    .fill(item.hit ? Theme.green.opacity(0.15) : Color.white.opacity(0.04))
                    .frame(width: 24, height: 24)
                if item.hit {
                    Image(systemName: "checkmark")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(Theme.green)
                } else {
                    Circle()
                        .stroke(Color.white.opacity(0.15), lineWidth: 1.5)
                        .frame(width: 12, height: 12)
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(item.label)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(item.hit ? .white : Theme.textSecondary)

                if item.hit, let quote = item.quote {
                    Text(quoted(quote))
                        .font(.system(size: 13))
                        .foregroundStyle(Theme.teal.opacity(0.8))
                        .italic()
                }

                Text(item.explanation)
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textMuted)
                    .lineSpacing(2)

                if let effect = item.effectOnCharacter {
                    HStack(alignment: .top, spacing: 6) {
                        CharacterPortrait(character: scenario.character, categoryColor: Theme.categoryColor(scenario.category), size: 20)
                        Text(effect)
                            .font(.system(size: 12))
                            .foregroundStyle(Theme.textMuted)
                            .italic()
                    }
                    .padding(8)
                    .background(Color.white.opacity(0.02))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .padding(12)
        .background(
            item.hit ? Theme.green.opacity(0.04) : Theme.cardBackground
        )
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(item.hit ? Theme.green.opacity(0.15) : Theme.cardBorder, lineWidth: 1)
        )
    }

    // MARK: - Moments

    @ViewBuilder
    private func momentsSection(analysis: AnalysisResult) -> some View {
        // Strongest
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Strongest Moment", systemImage: "flame.fill", color: Theme.green)

            VStack(alignment: .leading, spacing: 8) {
                Text(quoted(analysis.strongest_moment.quote))
                    .font(.system(size: 15))
                    .foregroundStyle(.white)
                    .italic()
                Text(analysis.strongest_moment.explanation)
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.green.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Theme.green.opacity(0.2), lineWidth: 1)
            )
        }

        // Weakest
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Weakest Moment", systemImage: "exclamationmark.triangle.fill", color: Theme.orange)

            VStack(alignment: .leading, spacing: 8) {
                Text(quoted(analysis.weakest_moment.quote))
                    .font(.system(size: 15))
                    .foregroundStyle(.white)
                    .italic()
                Text(analysis.weakest_moment.explanation)
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.textSecondary)

                if let alt = analysis.weakest_moment.alternativePhrase {
                    HStack(alignment: .top, spacing: 8) {
                        Text("Try instead:")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(Theme.teal)
                        Text("\"\(alt)\"")
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.teal.opacity(0.8))
                            .italic()
                    }
                    .padding(10)
                    .background(Theme.teal.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.orange.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Theme.orange.opacity(0.2), lineWidth: 1)
            )
        }
    }

    // MARK: - NLP Grid

    @ViewBuilder
    private func nlpSection(analysis: AnalysisResult) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Influence Patterns", systemImage: "diamond.fill", color: Theme.purple)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(analysis.nlp_patterns) { pattern in
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 6) {
                            Circle()
                                .fill(pattern.found ? Theme.green : Theme.orange)
                                .frame(width: 8, height: 8)
                            Text(pattern.pattern)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(.white)
                                .lineLimit(1)
                        }

                        Text(pattern.explanation)
                            .font(.system(size: 12))
                            .foregroundStyle(Theme.textMuted)
                            .lineLimit(3)

                        if let example = pattern.example {
                            Text(quoted(example))
                                .font(.system(size: 11))
                                .foregroundStyle(Theme.teal.opacity(0.7))
                                .italic()
                                .lineLimit(2)
                        }
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        pattern.found ? Theme.green.opacity(0.04) : Theme.cardBackground
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(
                                pattern.found ? Theme.green.opacity(0.15) : Theme.cardBorder,
                                lineWidth: 1
                            )
                    )
                }
            }
        }
    }

    // MARK: - Rewrite

    @ViewBuilder
    private func rewriteSection(analysis: AnalysisResult) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Your Rewrite", systemImage: "target", color: Theme.teal)

            VStack(alignment: .leading, spacing: 8) {
                Text("How a master would open this scenario:")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textMuted)
                Text(analysis.rewrite)
                    .font(.system(size: 15))
                    .foregroundStyle(.white)
                    .italic()
                    .lineSpacing(4)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.teal.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Theme.teal.opacity(0.2), lineWidth: 1)
            )
        }
    }

    // MARK: - Power Move

    @ViewBuilder
    private func powerMoveSection(analysis: AnalysisResult) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Power Move", systemImage: "bolt.fill", color: Theme.gold)

            Text(analysis.power_move)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)
                .lineSpacing(4)
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.gold.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Theme.gold.opacity(0.2), lineWidth: 1)
                )
        }
    }

    // MARK: - Insights Row

    @ViewBuilder
    private func insightsSection(analysis: AnalysisResult) -> some View {
        HStack(spacing: 12) {
            insightCard("Frame Control", analysis.frame_control)
            insightCard("Emotional Arc", analysis.emotional_arc)
        }
    }

    @ViewBuilder
    private func insightCard(_ label: String, _ text: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Theme.teal)
                .textCase(.uppercase)
            Text(text)
                .font(.system(size: 13))
                .foregroundStyle(Theme.textSecondary)
                .lineSpacing(2)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Theme.cardBorder, lineWidth: 1)
        )
    }

    // MARK: - Transcript

    /// Only words that were really spoken get quotation marks.
    private func quoted(_ quote: String) -> String {
        wasSaid(quote, in: appState.transcript) ? "\"\(quote)\"" : "\(quote) (the reviewer's wording, not in your transcript)"
    }

    @ViewBuilder
    private func transcriptSection() -> some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Your Transcript", systemImage: "doc.text", color: Theme.textMuted)

            Text(appState.transcript)
                .font(.system(size: 14))
                .foregroundStyle(Theme.textSecondary)
                .lineSpacing(3)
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

    // MARK: - Actions

    @ViewBuilder
    private func actionsSection(scenario: Scenario) -> some View {
        VStack(spacing: 12) {
            PrimaryButton(title: "New Scenario") {
                appState.startNewScenario()
            }

            GhostButton(title: "Retry This One") {
                appState.briefingTab = .profile
                appState.phase = .briefing
            }
        }
    }

    // MARK: - Helpers

    @ViewBuilder
    private func sectionTitle(_ title: String, systemImage: String, color: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: systemImage)
                .font(.system(size: 14))
                .foregroundStyle(color)
            Text(title)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
        }
    }
}

/// Whether a quoted passage is in the transcript, ignoring case, punctuation and "..." between parts.
func wasSaid(_ quote: String, in transcript: String) -> Bool {
    func plain(_ t: String) -> String {
        t.lowercased().components(separatedBy: CharacterSet.alphanumerics.inverted).filter { !$0.isEmpty }.joined(separator: " ")
    }
    let said = " \(plain(transcript)) "
    let parts = quote.replacingOccurrences(of: "...", with: "\u{2026}").components(separatedBy: "\u{2026}").map(plain).filter { !$0.isEmpty }
    return !parts.isEmpty && parts.allSatisfy { said.contains(" \($0) ") }
}
