//
//  AIExtras.swift
//  Notch Apple
//
//  Pro additions to the AI tab:
//   • Saved prompts: questions you ask often, one click away.
//   • Slash commands: /summarize, /explain, /eli5, /fix, /translate fr: …, /code, /web, /help.
//   • Web search: the question goes to DuckDuckGo, the top results are given to the model,
//     and the answer lists them as sources.
//   • Clipboard actions: summarise, translate or fix the copied text; the result is copied back.
//

import AppKit
import AVFoundation
import Speech
import SwiftUI

// MARK: - Saved prompts

struct SavedPrompt: Codable, Identifiable, Hashable {
    var id = UUID()
    var title: String
    var text: String
}

@MainActor
final class AIExtras: ObservableObject {
    static let shared = AIExtras()

    @Published var prompts: [SavedPrompt] { didSet { save(prompts, "ai.savedPrompts") } }

    private init() {
        prompts = Self.load("ai.savedPrompts") ?? [
            SavedPrompt(title: "Summarise my clipboard", text: "/summarize"),
            SavedPrompt(title: "Explain like I'm 12", text: "Explain this like I'm 12: "),
        ]
    }

    private func save<T: Encodable>(_ value: T, _ key: String) { UserDefaults.standard.set(try? JSONEncoder().encode(value), forKey: key) }
    private static func load<T: Decodable>(_ key: String) -> T? {
        UserDefaults.standard.data(forKey: key).flatMap { try? JSONDecoder().decode(T.self, from: $0) }
    }
}

// MARK: - Dictation (NotchAI and the Racing game)

@MainActor
final class VoiceInput: ObservableObject {
    static let shared = VoiceInput()
    @Published private(set) var isListening = false
    @Published private(set) var problem: String?

    private let engine = AVAudioEngine()
    private var request: SFSpeechAudioBufferRecognitionRequest?
    private var task: SFSpeechRecognitionTask?
    private var onText: ((String) -> Void)?

    func toggle(onText: @escaping (String) -> Void) {
        isListening ? stop() : start(onText: onText)
    }

    func start(onText: @escaping (String) -> Void) {
        problem = nil
        SFSpeechRecognizer.requestAuthorization { status in
            Task { @MainActor in
                guard status == .authorized else {
                    self.problem = "Allow Speech Recognition in System Settings → Privacy & Security to dictate."
                    return
                }
                self.begin(onText: onText)
            }
        }
    }

    private func begin(onText: @escaping (String) -> Void) {
        guard let recognizer = SFSpeechRecognizer(), recognizer.isAvailable else { problem = "Dictation isn't available right now."; return }
        let req = SFSpeechAudioBufferRecognitionRequest()
        req.shouldReportPartialResults = true
        // Stay on this Mac when it can.
        if recognizer.supportsOnDeviceRecognition { req.requiresOnDeviceRecognition = true }
        let input = engine.inputNode
        input.removeTap(onBus: 0)
        input.installTap(onBus: 0, bufferSize: 1024, format: input.outputFormat(forBus: 0)) { buffer, _ in req.append(buffer) }
        do { engine.prepare(); try engine.start() } catch { problem = "Couldn't use the microphone: \(error.localizedDescription)"; return }
        request = req
        self.onText = onText
        isListening = true
        task = recognizer.recognitionTask(with: req) { result, error in
            Task { @MainActor in
                if let result { self.onText?(result.bestTranscription.formattedString) }
                if error != nil || result?.isFinal == true { self.stop() }
            }
        }
    }

    func stop() {
        engine.stop()
        engine.inputNode.removeTap(onBus: 0)
        request?.endAudio()
        task?.cancel()
        request = nil; task = nil
        isListening = false
    }
}

// MARK: - Clipboard actions

@MainActor
enum ClipboardAI {
    enum Action: String, CaseIterable, Identifiable {
        case summarize, fix, translate, explain
        var id: String { rawValue }
        var title: String {
            switch self {
            case .summarize: "Summarise"
            case .fix: "Fix grammar"
            case .translate: "Translate to English"
            case .explain: "Explain"
            }
        }
        var instruction: String {
            switch self {
            case .summarize: "Summarise this in a few short bullet points. Reply with the summary only."
            case .fix: "Fix the grammar, spelling and punctuation of this text. Keep the wording and tone. Reply with the corrected text only."
            case .translate: "Translate this into English. Reply with the translation only."
            case .explain: "Explain this briefly and clearly."
            }
        }
    }

    /// Runs `action` on `text` with the chosen AI provider and copies the result.
    static func run(_ action: Action, on text: String) {
        guard Entitlements.shared.canUse(.clipboardAI) else { return }
        let config = AIConfig.shared
        LiveActivityCenter.shared.flash(LiveActivity(symbol: "sparkles", label: "\(action.title)…", tint: NSColor(Theme.accentBright)), seconds: 3)
        Task {
            var out = ""
            do {
                let msg = ChatMessage(role: .user, text: "\(action.instruction)\n\n---\n\(text.prefix(20_000))")
                for try await piece in AIClient.stream([msg], provider: config.provider, model: config.model, system: AIClient.system(for: nil)) { out += piece }
                NSPasteboard.general.clearContents()
                NSPasteboard.general.setString(MathText.plain(out), forType: .string)
                LiveActivityCenter.shared.flash(LiveActivity(symbol: "doc.on.clipboard.fill", label: "Copied", tint: .systemGreen), seconds: 2)
            } catch {
                LiveActivityCenter.shared.flash(LiveActivity(symbol: "exclamationmark.triangle.fill", label: "AI failed", tint: .systemOrange), seconds: 3)
                Notifier.post(title: "Clipboard AI didn't work", body: error.localizedDescription)
            }
        }
    }
}

// MARK: - UI

/// The AI tab's toolbar: saved prompts and web search.
struct AIExtrasBar: View {
    @ObservedObject var model: ClaudeChatModel
    @ObservedObject private var extras = AIExtras.shared
    @ObservedObject private var entitlements = Entitlements.shared

    var body: some View {
        HStack(spacing: 4) {
            Menu {
                ForEach(extras.prompts) { p in
                    Button(p.title) {
                        guard model.allowed(.personas) else { return }
                        model.draft = p.text
                        if !p.text.hasSuffix(" ") && !p.text.hasSuffix(":") { model.send() }
                    }
                }
                if extras.prompts.isEmpty { Text("No saved prompts yet") }
                Divider()
                Button("Save what I've typed") {
                    guard model.allowed(.personas), !model.draft.isEmpty else { return }
                    extras.prompts.append(SavedPrompt(title: String(model.draft.prefix(40)), text: model.draft))
                }
                .disabled(model.draft.isEmpty)
            } label: { Image(systemName: "text.badge.star") }
            .menuStyle(.borderlessButton).fixedSize()
            .help("Saved prompts (Pro)")

            Toggle(isOn: Binding(get: { model.webSearch }, set: { on in if !on || model.allowed(.webSearch) { model.webSearch = on } })) {
                Image(systemName: "globe")
            }
            .toggleStyle(.button).buttonStyle(MetalPlainStyle())
            .foregroundStyle(model.webSearch ? Theme.accentBright : Theme.textSecondary)
            .help(model.webSearch ? "Web search on: answers cite their sources" : "Search the web for the next answers (Pro)")
            .accessibilityLabel("Web search")
        }
        .font(.system(size: 13))
    }
}

/// Settings → AI: saved prompts (Pro).
struct SavedPromptsSettings: View {
    @ObservedObject private var extras = AIExtras.shared
    @ObservedObject private var entitlements = Entitlements.shared

    var body: some View {
        Section {
            ForEach($extras.prompts) { $p in
                HStack {
                    TextField("Title", text: $p.title).frame(width: 180)
                    TextField("Prompt", text: $p.text)
                    Button(role: .destructive) { extras.prompts.removeAll { $0.id == p.id } } label: { Image(systemName: "trash") }
                        .buttonStyle(.borderless).metalHover()
                }
            }
            Button("Add a prompt") { extras.prompts.append(SavedPrompt(title: "New prompt", text: "")) }
        } header: {
            HStack(spacing: 6) {
                Text("Saved prompts")
                if !entitlements.canUse(.personas) { TierBadge(tier: .pro) }
            }
        } footer: {
            Text("A prompt ending in a space or colon is put in the box for you to finish; anything else is sent straight away. Slash commands: \(SlashCommand.helpText).")
        }
        .disabled(!entitlements.canUse(.personas))
    }
}
