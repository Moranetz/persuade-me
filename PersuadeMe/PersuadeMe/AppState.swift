import SwiftUI
import Observation

@Observable
final class AppState {
    var phase: AppPhase = .landing
    var currentScenario: Scenario?
    var transcript: String = ""
    var analysis: AnalysisResult?
    var error: String?
    var processingStep: String = ""
    var recordingTime: Int = 0
    var waveformLevels: [CGFloat] = Array(repeating: 0.05, count: 32)
    var showBurst: Bool = false
    var revealStep: Int = 0
    var briefingTab: BriefingTab = .profile
    var apiKey: String = ""
    var showSettings: Bool = false

    init() {
        if let saved = UserDefaults.standard.string(forKey: "claude_api_key") {
            apiKey = saved
        }
    }

    func saveAPIKey() {
        UserDefaults.standard.set(apiKey, forKey: "claude_api_key")
    }

    func selectScenario(_ scenario: Scenario) {
        currentScenario = scenario
        error = nil
        analysis = nil
        transcript = ""
        showBurst = false
        revealStep = 0
        phase = .scenario
    }

    func startNewScenario() {
        phase = .generating
    }

    func reset() {
        phase = .landing
        currentScenario = nil
        transcript = ""
        analysis = nil
        error = nil
        processingStep = ""
        recordingTime = 0
        waveformLevels = Array(repeating: 0.05, count: 32)
        showBurst = false
        revealStep = 0
    }
}
