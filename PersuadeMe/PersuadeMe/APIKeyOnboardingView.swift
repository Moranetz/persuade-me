import SwiftUI

struct APIKeyOnboardingView: View {
    @Environment(AppState.self) private var appState
    @State private var keyInput = ""
    @State private var appeared = false

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "key.fill")
                    .font(.system(size: 36))
                    .foregroundStyle(Theme.teal)
                    .scaleEffect(appeared ? 1 : 0.5)
                    .animation(.spring(response: 0.6, dampingFraction: 0.6), value: appeared)

                Text("One thing first")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)

                Text("Persuade Me uses Claude AI to analyze your persuasion skills in real-time. You'll need an API key.")
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)

                VStack(alignment: .leading, spacing: 8) {
                    StepRow(number: 1, text: "Go to console.anthropic.com")
                    StepRow(number: 2, text: "Create an account")
                    StepRow(number: 3, text: "Generate an API key")
                    StepRow(number: 4, text: "Paste it below")
                }
                .padding(.horizontal, 40)

                TextField("sk-ant-...", text: $keyInput)
                    .textFieldStyle(.plain)
                    .font(.system(size: 15, design: .monospaced))
                    .foregroundStyle(.white)
                    .padding(16)
                    .background(Theme.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Theme.cardBorder, lineWidth: 1)
                    )
                    .padding(.horizontal, 32)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)

                PrimaryButton(title: "Save & Start") {
                    let trimmed = keyInput.trimmingCharacters(in: .whitespacesAndNewlines)
                    guard !trimmed.isEmpty else { return }
                    appState.apiKey = trimmed
                    appState.saveAPIKey()
                }
                .disabled(keyInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .padding(.horizontal, 32)

                Text("Your key is kept in this phone's Keychain.\nIt's only sent to Anthropic, with what you say.")
                    .font(.system(size: 12))
                    .foregroundStyle(Theme.textMuted)
                    .multilineTextAlignment(.center)

                Spacer()
            }
        }
        .onAppear { appeared = true }
    }
}

struct StepRow: View {
    let number: Int
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Text("\(number)")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Theme.teal)
                .frame(width: 24, height: 24)
                .background(Circle().fill(Theme.teal.opacity(0.15)))

            Text(text)
                .font(.system(size: 14))
                .foregroundStyle(Theme.textSecondary)
        }
    }
}
