import SwiftUI

enum Theme {
    // Primary palette
    static let teal = Color(hex: "22D1EE")
    static let purple = Color(hex: "A78BFA")
    static let gold = Color(hex: "F7C948")
    static let orange = Color(hex: "FF6B35")
    static let pink = Color(hex: "F472B6")
    static let green = Color(hex: "34D399")

    // Background
    static let background = Color(hex: "0A0A12")
    static let cardBackground = Color(hex: "14141F")
    static let cardBorder = Color.white.opacity(0.06)

    // Text
    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.6)
    static let textMuted = Color.white.opacity(0.4)

    static func categoryColor(_ category: ScenarioCategory) -> Color {
        switch category {
        case .access: return orange
        case .investor: return teal
        case .negotiate: return purple
        case .network: return gold
        case .authority: return pink
        case .recover: return green
        }
    }

    static func scoreColor(_ score: Int) -> Color {
        if score >= 75 { return teal }
        if score >= 50 { return purple }
        if score >= 30 { return gold }
        return orange
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = ((int >> 24) & 0xFF, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
