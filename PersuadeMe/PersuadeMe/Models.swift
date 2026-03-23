import Foundation

// MARK: - Scenario Category

enum ScenarioCategory: String, Codable, CaseIterable {
    case access
    case investor
    case negotiate
    case network
    case authority
    case recover

    var label: String {
        switch self {
        case .access: return "Getting Access"
        case .investor: return "Investor Relations"
        case .negotiate: return "Negotiation"
        case .network: return "Networking"
        case .authority: return "Managing Up"
        case .recover: return "Damage Control"
        }
    }

    var icon: String {
        switch self {
        case .access: return "door.left.hand.open"
        case .investor: return "banknote"
        case .negotiate: return "scalemass"
        case .network: return "person.2"
        case .authority: return "crown"
        case .recover: return "wrench.and.screwdriver"
        }
    }

}

// MARK: - Character

struct Character: Codable, Equatable {
    let name: String
    let age: Int
    let role: String
    let personality: String
    let values: [String]
    let fears: [String]
    let decisionStyle: String
    let currentMood: String
    let avatar: String
}

// MARK: - Strategic Brief

struct StrategicBrief: Codable, Equatable {
    let psychProfile: String
    let approachStrategy: String
    let framingTechniques: [String]
    let openingMoves: [String]
    let landmines: [String]
    let powerDynamic: String
    let nlpTechniques: [String]
}

// MARK: - Scenario

struct Scenario: Codable, Equatable, Identifiable {
    let id: String
    let category: ScenarioCategory
    let title: String
    let situation: String
    let objective: String
    let stakes: String
    let character: Character
    let setting: String
    let timeContext: String
    let insiderTip: String
    let difficulty: Int
    let briefing: StrategicBrief
}

// MARK: - Analysis Result

struct ChecklistItem: Codable, Identifiable {
    var id: String { "\(rank)-\(label)" }
    let label: String
    let hit: Bool
    let quote: String?
    let explanation: String
    let rank: Int
    let effectOnCharacter: String?
}

struct NLPInsight: Codable, Identifiable {
    var id: String { pattern }
    let pattern: String
    let found: Bool
    let explanation: String
    let example: String?
}

struct MomentAnalysis: Codable {
    let quote: String
    let explanation: String
    let alternativePhrase: String?
}

struct SpeakerProfile: Codable {
    let label: String
    let explanation: String
}

struct AnalysisResult: Codable {
    let overall_score: Int
    let character_reaction: String
    let persuasion_succeeded: Bool
    let checklist: [ChecklistItem]
    let strongest_moment: MomentAnalysis
    let weakest_moment: MomentAnalysis
    let nlp_patterns: [NLPInsight]
    let rapport_score: Int
    let rapport_notes: String
    let frame_control: String
    let emotional_arc: String
    let power_move: String
    let rewrite: String
    let speaker_profile: SpeakerProfile
}

// MARK: - App Phase

enum AppPhase: String {
    case landing
    case generating
    case scenario
    case briefing
    case recording
    case processing
    case results
}

// MARK: - Briefing Tab

enum BriefingTab: String, CaseIterable {
    case profile
    case approach
    case nlp

    var label: String {
        switch self {
        case .profile: return "Psych Profile"
        case .approach: return "Approach"
        case .nlp: return "NLP & Influence"
        }
    }
}
