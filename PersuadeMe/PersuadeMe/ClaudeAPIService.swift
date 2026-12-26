import Foundation

enum ClaudeAPIError: LocalizedError {
    case noAPIKey
    case networkError(String)
    case invalidResponse
    case parseError(String)

    var errorDescription: String? {
        switch self {
        case .noAPIKey: return "No API key set. Go to Settings to add your Claude API key."
        case .networkError(let msg): return "Network error: \(msg)"
        case .invalidResponse: return "Invalid response from Claude API."
        case .parseError(let msg): return "Failed to parse analysis: \(msg)"
        }
    }
}

struct ClaudeAPIService {

    static func analyze(transcript: String, scenario: Scenario, apiKey: String) async throws -> AnalysisResult {
        guard !apiKey.isEmpty else { throw ClaudeAPIError.noAPIKey }

        let systemPrompt = buildSystemPrompt(scenario: scenario)

        let requestBody: [String: Any] = [
            "model": "claude-sonnet-5-5",
            "thinking": ["type": "between_tools"],
            "max_tokens": 3000,
            "system": systemPrompt,
            "messages": [
                ["role": "user", "content": "Transcript:\n\(transcript)"]
            ]
        ]

        let jsonData = try JSONSerialization.data(withJSONObject: requestBody)

        var request = URLRequest(url: URL(string: "https://api.anthropic.com/v1/messages")!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
        request.httpBody = jsonData
        request.timeoutInterval = 60

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw ClaudeAPIError.invalidResponse
        }

        guard httpResponse.statusCode == 200 else {
            let body = String(data: data, encoding: .utf8) ?? "Unknown error"
            throw ClaudeAPIError.networkError("HTTP \(httpResponse.statusCode): \(body)")
        }

        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let content = json["content"] as? [[String: Any]],
              let firstContent = content.first(where: { $0["type"] as? String == "text" }),
              let text = firstContent["text"] as? String else {
            throw ClaudeAPIError.invalidResponse
        }

        let cleaned = text
            .replacingOccurrences(of: "```json", with: "")
            .replacingOccurrences(of: "```", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard let resultData = cleaned.data(using: .utf8) else {
            throw ClaudeAPIError.parseError("Could not encode response as data")
        }

        do {
            let decoder = JSONDecoder()
            var result = try decoder.decode(AnalysisResult.self, from: resultData)
            // Sort checklist by rank
            result = AnalysisResult(
                overall_score: result.overall_score,
                character_reaction: result.character_reaction,
                persuasion_succeeded: result.persuasion_succeeded,
                checklist: result.checklist.sorted { $0.rank < $1.rank },
                strongest_moment: result.strongest_moment,
                weakest_moment: result.weakest_moment,
                nlp_patterns: result.nlp_patterns,
                rapport_score: result.rapport_score,
                rapport_notes: result.rapport_notes,
                frame_control: result.frame_control,
                emotional_arc: result.emotional_arc,
                power_move: result.power_move,
                rewrite: result.rewrite,
                speaker_profile: result.speaker_profile
            )
            return result
        } catch {
            throw ClaudeAPIError.parseError(error.localizedDescription)
        }
    }

    private static func buildSystemPrompt(scenario: Scenario) -> String {
        """
        You are a world-class influence coach who analyzes spoken persuasion attempts in realistic social scenarios.

        THE SCENARIO:
        "\(scenario.title)" \u{2014} \(scenario.situation)
        Objective: \(scenario.objective)
        Stakes: \(scenario.stakes)

        THE PERSON THEY'RE PERSUADING:
        Name: \(scenario.character.name) (\(scenario.character.age), \(scenario.character.role))
        Personality: \(scenario.character.personality)
        Values: \(scenario.character.values.joined(separator: ", "))
        Fears: \(scenario.character.fears.joined(separator: ", "))
        Decision style: \(scenario.character.decisionStyle)
        Current mood: \(scenario.character.currentMood)

        STRATEGIC CONTEXT:
        \(scenario.briefing.psychProfile)
        Power dynamic: \(scenario.briefing.powerDynamic)

        Analyze the transcript and return ONLY a JSON object (no markdown, no preamble):

        {
          "overall_score": <0-100 integer. Be honest. Most first attempts: 25-50>,
          "character_reaction": "<2-3 sentences. How \(scenario.character.name) would actually react to this speech. Write in character.>",
          "persuasion_succeeded": <boolean>,
          "checklist": [
            {
              "label": "<specific technique or move relevant to THIS scenario>",
              "hit": <boolean>,
              "quote": "<exact quote if hit, null if missed>",
              "explanation": "<why this matters for \(scenario.character.name) specifically>",
              "rank": <1-10 integer, 1 = most critical for THIS scenario>,
              "effectOnCharacter": "<if hit: how \(scenario.character.name) reacts. if missed: what they would have responded to>"
            }
          ],
          "strongest_moment": {
            "quote": "<exact quote>",
            "explanation": "<why this worked on \(scenario.character.name)>",
            "alternativePhrase": null
          },
          "weakest_moment": {
            "quote": "<exact quote or description>",
            "explanation": "<why this failed with \(scenario.character.name)>",
            "alternativePhrase": "<what they should have said instead>"
          },
          "nlp_patterns": [
            {
              "pattern": "<one of: Presupposition, Anchoring, Pattern Interrupt, Reframing, Mirroring, Plain Request, Common Ground, Picturing the Result. Never credit hidden commands or yes-sets>",
              "found": <boolean>,
              "explanation": "<what they did or could have done>",
              "example": "<specific phrase example>"
            }
          ],
          "rapport_score": <0-100>,
          "rapport_notes": "<1-2 sentences on rapport quality>",
          "frame_control": "<who controlled the conversational frame and why>",
          "emotional_arc": "<how the speaker's energy/confidence moved through the speech>",
          "power_move": "<one advanced technique they should try next time>",
          "rewrite": "<rewrite their opening 2-3 sentences. Show them how a master would open this exact scenario>",
          "speaker_profile": {
            "label": "<one of: The Strategist, The Empath, The Closer, The Bulldozer, The Rambler, The Natural, The Professor, The Charmer>",
            "explanation": "<1 sentence>"
          }
        }

        Generate 8-12 checklist items ranked by importance to THIS specific scenario.
        Checklist should include scenario-specific moves (not generic persuasion techniques).
        Be brutally honest. Score fairly. The speaker is here to learn real skills.
        """
    }
}
