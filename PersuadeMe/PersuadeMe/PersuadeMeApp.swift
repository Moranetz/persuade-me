import SwiftUI
import Combine

@main
struct PersuadeMeApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(appState)
                .preferredColorScheme(.dark)
                .onReceive(Timer.publish(every: 10, on: .main, in: .common).autoconnect()) { _ in
                    ReviewManager.shared.addPlayTime(10)
                }
        }
    }
}
