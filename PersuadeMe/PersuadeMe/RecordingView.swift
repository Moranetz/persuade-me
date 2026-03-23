import SwiftUI

struct RecordingView: View {
    @Environment(AppState.self) private var appState
    @State private var speechManager = SpeechManager()
    @State private var recordingTimer: Timer?
    @State private var startTime: Date?
    @State private var hasStartedRecording = false

    var body: some View {
        guard let scenario = appState.currentScenario else { return AnyView(EmptyView()) }

        return AnyView(
            VStack(spacing: 24) {
                Spacer()

                // Recording indicator
                HStack(spacing: 8) {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 10, height: 10)
                        .opacity(pulseOpacity)

                    Text("RECORDING")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(Color.red)
                        .tracking(1.5)
                }

                // Target info
                HStack(spacing: 0) {
                    Text("Speaking to ")
                        .foregroundStyle(Theme.textSecondary)
                    Text(scenario.character.name)
                        .foregroundStyle(.white)
                        .fontWeight(.semibold)
                    Text(" \u{2014} \(scenario.title)")
                        .foregroundStyle(Theme.textSecondary)
                }
                .font(.system(size: 14))

                // Timer
                Text(formattedTime)
                    .font(.system(size: 48, weight: .light, design: .monospaced))
                    .foregroundStyle(Theme.teal)

                // Waveform
                WaveformView(levels: speechManager.waveformLevels)
                    .padding(.horizontal, 24)

                // Live transcript
                ScrollView {
                    Text(speechManager.transcript.isEmpty ? "Listening..." : speechManager.transcript)
                        .font(.system(size: 15))
                        .foregroundStyle(speechManager.transcript.isEmpty ? Theme.textMuted : Theme.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                }
                .frame(maxHeight: 150)
                .background(Theme.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal, 20)

                Text("Take your time. Speak naturally. Stop when you're done.")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textMuted)

                // Stop button
                Button {
                    stopRecording()
                } label: {
                    Text(appState.recordingTime < 10 ? "Keep going... \(10 - appState.recordingTime)s" : "I'm done")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            appState.recordingTime < 10
                                ? Color.gray.opacity(0.3)
                                : Color.red.opacity(0.8)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(appState.recordingTime < 10)
                .padding(.horizontal, 32)

                Spacer()
            }
            .task {
                await beginRecording()
            }
            .onDisappear {
                cleanUp()
            }
        )
    }

    private var pulseOpacity: Double {
        let t = Date().timeIntervalSince1970
        return 0.3 + 0.7 * abs(sin(t * 2))
    }

    private var formattedTime: String {
        let s = appState.recordingTime
        return String(format: "%d:%02d", s / 60, s % 60)
    }

    private func beginRecording() async {
        guard !hasStartedRecording else { return }
        hasStartedRecording = true

        let granted = await speechManager.requestPermissions()
        guard granted else {
            appState.error = speechManager.error ?? "Permission denied."
            appState.phase = .scenario
            return
        }

        do {
            try speechManager.startRecording()
            startTime = Date()
            appState.recordingTime = 0

            recordingTimer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { _ in
                if let start = startTime {
                    appState.recordingTime = Int(Date().timeIntervalSince(start))
                }
            }
        } catch {
            appState.error = "Failed to start recording: \(error.localizedDescription)"
            appState.phase = .scenario
        }
    }

    private func stopRecording() {
        recordingTimer?.invalidate()
        recordingTimer = nil
        speechManager.stopRecording()

        let transcript = speechManager.transcript.trimmingCharacters(in: .whitespacesAndNewlines)
        appState.transcript = transcript

        if transcript.count < 10 {
            appState.error = "Couldn't capture speech. Speak clearly and try again."
            appState.phase = .scenario
            return
        }

        appState.phase = .processing
        appState.processingStep = "Capturing your words..."

        Task {
            try? await Task.sleep(for: .seconds(1))
            await analyzeTranscript(transcript)
        }
    }

    private func analyzeTranscript(_ text: String) async {
        guard let scenario = appState.currentScenario else { return }
        appState.processingStep = "Reading \(scenario.character.name)'s reaction..."

        do {
            let result = try await ClaudeAPIService.analyze(
                transcript: text,
                scenario: scenario,
                apiKey: appState.apiKey
            )
            await MainActor.run {
                appState.analysis = result
                appState.showBurst = true
                ReviewManager.shared.incrementAnalysisCount()
                ReviewManager.shared.checkAndPromptReview(score: result.overall_score)

                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    appState.phase = .results
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                    appState.revealStep = 1
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    appState.revealStep = 2
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.8) {
                    appState.revealStep = 3
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.4) {
                    appState.revealStep = 4
                }
            }
        } catch {
            await MainActor.run {
                appState.error = error.localizedDescription
                appState.phase = .scenario
            }
        }
    }

    private func cleanUp() {
        recordingTimer?.invalidate()
        recordingTimer = nil
        speechManager.stopRecording()
    }
}
