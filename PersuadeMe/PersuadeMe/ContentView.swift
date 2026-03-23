import SwiftUI

struct ContentView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            // Ambient gradient background
            RadialGradient(
                colors: [Theme.teal.opacity(0.03), Color.clear],
                center: .top,
                startRadius: 0,
                endRadius: 500
            )
            .ignoresSafeArea()

            Group {
                if appState.apiKey.isEmpty && appState.phase == .landing {
                    APIKeyOnboardingView()
                        .transition(.opacity)
                } else {
                switch appState.phase {
                case .landing:
                    LandingView()
                        .transition(.opacity)
                case .generating:
                    SlotMachineView()
                        .transition(.opacity)
                case .scenario:
                    ScenarioView()
                        .transition(.opacity)
                case .briefing:
                    BriefingView()
                        .transition(.opacity)
                case .recording:
                    RecordingView()
                        .transition(.opacity)
                case .processing:
                    ProcessingView()
                        .transition(.opacity)
                case .results:
                    ResultsView()
                        .transition(.opacity)
                }
                }
            }
            .animation(.easeInOut(duration: 0.4), value: appState.phase.rawValue)
            .animation(.easeInOut(duration: 0.4), value: appState.apiKey.isEmpty)
        }
        .sheet(isPresented: Bindable(appState).showSettings) {
            SettingsView()
                .environment(appState)
        }
    }
}

// MARK: - Processing View

struct ProcessingView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        VStack(spacing: 24) {
            ProgressView()
                .progressViewStyle(.circular)
                .tint(Theme.teal)
                .scaleEffect(1.5)

            Text(appState.processingStep)
                .font(.system(size: 16))
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Settings View

struct SettingsView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        @Bindable var state = appState
        NavigationStack {
            Form {
                Section {
                    SecureField("sk-ant-...", text: $state.apiKey)
                        .font(.system(size: 14, design: .monospaced))
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                } header: {
                    Text("Claude API Key")
                } footer: {
                    Text("Your key is stored locally on this device only. Get one at console.anthropic.com")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        appState.saveAPIKey()
                        dismiss()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium])
    }
}
