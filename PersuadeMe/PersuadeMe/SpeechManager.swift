import AVFoundation
import Speech
import SwiftUI

@Observable
final class SpeechManager {
    var isRecording = false
    var transcript = ""
    var waveformLevels: [CGFloat] = Array(repeating: 0.05, count: 32)
    var error: String?

    private var audioEngine: AVAudioEngine?
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private let speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
    private var displayLink: CADisplayLink?
    private var audioLevelBuffer: [Float] = Array(repeating: 0, count: 32)
    private var bufferIndex = 0
    private var spoken = SpokenText()

    func requestPermissions() async -> Bool {
        let speechStatus = await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(returning: status)
            }
        }
        guard speechStatus == .authorized else {
            error = "Speech recognition permission denied."
            return false
        }

        let audioStatus = await AVAudioApplication.requestRecordPermission()
        guard audioStatus else {
            error = "Microphone permission denied."
            return false
        }

        return true
    }

    func startRecording() throws {
        stopRecording()

        let audioSession = AVAudioSession.sharedInstance()
        try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
        try audioSession.setActive(true, options: .notifyOthersOnDeactivation)

        let engine = AVAudioEngine()
        self.audioEngine = engine

        let request = SFSpeechAudioBufferRecognitionRequest()
        request.shouldReportPartialResults = true
        request.addsPunctuation = true
        self.recognitionRequest = request

        let inputNode = engine.inputNode
        let recordingFormat = inputNode.outputFormat(forBus: 0)

        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { [weak self] buffer, _ in
            request.append(buffer)
            self?.processAudioBuffer(buffer)
        }

        engine.prepare()
        try engine.start()

        spoken = SpokenText()
        recognitionTask = speechRecognizer?.recognitionTask(with: request) { [weak self] result, error in
            guard let self else { return }
            if let result {
                self.spoken.hear(result.bestTranscription.formattedString, phraseEnded: result.speechRecognitionMetadata != nil)
                self.transcript = self.spoken.text
            }
            if error != nil {
                // Recognition ended or errored, but we keep recording
            }
        }

        isRecording = true
        startDisplayLink()
    }

    func stopRecording() {
        stopDisplayLink()

        audioEngine?.stop()
        audioEngine?.inputNode.removeTap(onBus: 0)
        recognitionRequest?.endAudio()
        recognitionTask?.cancel()

        audioEngine = nil
        recognitionRequest = nil
        recognitionTask = nil

        isRecording = false

        try? AVAudioSession.sharedInstance().setActive(false)
    }

    private func processAudioBuffer(_ buffer: AVAudioPCMBuffer) {
        guard let channelData = buffer.floatChannelData?[0] else { return }
        let frameLength = Int(buffer.frameLength)
        var sum: Float = 0
        for i in 0..<frameLength {
            sum += abs(channelData[i])
        }
        let avg = sum / Float(max(frameLength, 1))
        let level = min(1.0, avg * 5.0)

        audioLevelBuffer[bufferIndex % 32] = level
        bufferIndex += 1
    }

    private func startDisplayLink() {
        let link = CADisplayLink(target: self, selector: #selector(updateWaveform))
        link.preferredFrameRateRange = CAFrameRateRange(minimum: 15, maximum: 30, preferred: 30)
        link.add(to: .main, forMode: .common)
        displayLink = link
    }

    private func stopDisplayLink() {
        displayLink?.invalidate()
        displayLink = nil
    }

    @objc private func updateWaveform() {
        var newLevels: [CGFloat] = []
        for i in 0..<32 {
            let raw = CGFloat(audioLevelBuffer[i])
            let smoothed = max(0.05, raw)
            newLevels.append(smoothed)
        }
        // Shift left and add latest
        waveformLevels = newLevels
    }
}
