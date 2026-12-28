import SwiftUI
import Observation
import Security

/// The key can spend the person's money, so it lives in the Keychain on this phone only.
/// UserDefaults is a plain file that iPhone backups copy.
enum APIKeyStore {
    private static let query: [String: Any] = [
        kSecClass as String: kSecClassGenericPassword,
        kSecAttrService as String: "PersuadeMe",
        kSecAttrAccount as String: "claude_api_key",
    ]

    static func load() -> String? {
        var q = query
        q[kSecReturnData as String] = true
        var out: CFTypeRef?
        guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess,
              let data = out as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    @discardableResult
    static func save(_ key: String) -> Bool {
        SecItemDelete(query as CFDictionary)
        guard !key.isEmpty else { return true }
        var q = query
        q[kSecValueData as String] = Data(key.utf8)
        q[kSecAttrAccessible as String] = kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        return SecItemAdd(q as CFDictionary, nil) == errSecSuccess
    }
}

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
        if let saved = APIKeyStore.load() {
            apiKey = saved
        } else if let old = UserDefaults.standard.string(forKey: "claude_api_key") {
            // Earlier versions kept it in UserDefaults. Move it, then clear the plain copy.
            apiKey = old
            if APIKeyStore.save(old) { UserDefaults.standard.removeObject(forKey: "claude_api_key") }
        }
    }

    func saveAPIKey() {
        APIKeyStore.save(apiKey)
    }

    /// Sends a speech for review. If that fails the speech is kept, so it can be sent again without re-recording.
    @MainActor
    func review(_ text: String) async {
        guard let scenario = currentScenario else { return }
        transcript = text
        error = nil
        revealStep = 0
        phase = .processing
        processingStep = "Reading \(scenario.character.name)'s reaction..."
        do {
            analysis = try await ClaudeAPIService.analyze(transcript: text, scenario: scenario, apiKey: apiKey)
            showBurst = true
            try? await Task.sleep(for: .seconds(0.6)); phase = .results
            for step in 1...4 {
                try? await Task.sleep(for: .seconds(0.7)); revealStep = step
            }
        } catch {
            self.error = (error as? URLError).map { _ in "Couldn't reach Anthropic. Check your connection, then send it again." } ?? error.localizedDescription
            phase = .scenario
        }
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
