import Foundation

/// Everything said so far. Since iOS 18 the recogniser can start its text again after a pause, handing
/// back only the newest phrase, and a task can end in the middle of a conversation. Showing the latest
/// result alone loses whatever came before, so finished phrases are set aside here.
struct SpokenText {
    private var done = ""
    private var phrase = ""
    private var phraseEnded = false

    var text: String { Self.joined(done, phrase) }

    /// Takes the newest result. True when it began a new phrase, so its words are all new.
    @discardableResult
    mutating func hear(_ latest: String, phraseEnded ended: Bool) -> Bool {
        guard !latest.isEmpty else { phraseEnded = phraseEnded || ended; return false }
        let fresh = startsAfresh(latest)
        if fresh { done = text }
        phrase = latest
        phraseEnded = ended
        return fresh
    }

    /// The recogniser stopped. What it heard is finished, whatever comes next.
    mutating func close() { done = text; phrase = ""; phraseEnded = false }

    private func startsAfresh(_ latest: String) -> Bool {
        let old = Self.words(phrase), new = Self.words(latest)
        guard !old.isEmpty else { return false }
        // Half the words gone isn't a correction.
        if old.count >= 4, new.count * 2 <= old.count { return true }
        // After a finished phrase, the same opening means the text carried on; any other means a new one.
        return phraseEnded && (new.count < old.count || Array(new.prefix(min(2, old.count))) != Array(old.prefix(2)))
    }

    private static func words(_ s: String) -> [String] {
        s.lowercased().split(whereSeparator: \.isWhitespace).map { $0.trimmingCharacters(in: .punctuationCharacters) }
    }
    private static func joined(_ a: String, _ b: String) -> String { a.isEmpty ? b : b.isEmpty ? a : a + " " + b }
}
