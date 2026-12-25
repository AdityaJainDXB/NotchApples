//
//  MeetingSummaryLogic.swift
//  Notch Apple
//
//  Meeting summaries (Ultimate): Voice Notes started from a calendar event. This builds the request sent to the
//  AI you chose (the transcript only, never the audio) and the note text that is saved to the meeting's note.
//  No screens, so it can be tested; the Windows app (meetingsummary.js) runs the same vectors.
//

import Foundation

enum MeetingSummaryLogic {
    /// What to tell people before recording. Laws differ by place; the safe habit is to ask everyone.
    static let consentReminder = "Tell everyone you're recording. Some places need everyone's OK."

    /// The AI request. The title is cut to one short line so it can't smuggle in extra instructions.
    static func prompt(title: String, transcript: String) -> String {
        let t = (title.split(whereSeparator: \.isNewline).first.map(String.init) ?? "").trimmingCharacters(in: .whitespaces)
        let name = t.isEmpty ? "Meeting" : String(t.prefix(80))
        return """
        This is the transcript of a meeting called "\(name)". Reply with these sections, in this order, using only what was said:
        Summary: 3 to 5 short bullet points.
        Decisions: what was agreed (or "none").
        Action items: who does what, and by when if it was said (or "none").
        Open questions: anything left unresolved (or "none").
        Do not invent names, dates or decisions.

        \(transcript)
        """
    }

    /// The AI request for an ordinary voice note.
    /// How far through a recording the transcription is, 0 to 1.
    static func progress(heardUpTo seconds: TimeInterval, of duration: TimeInterval) -> Double {
        duration > 0 ? min(1, max(0, seconds / duration)) : 0
    }

    /// How sure the recogniser was, averaged over the words it scored; nil when it scored none (0 means "no score").
    static func accuracy(_ confidences: [Float]) -> Double? {
        let scored = confidences.filter { $0 > 0 }
        return scored.isEmpty ? nil : Double(scored.reduce(0, +)) / Double(scored.count)
    }

    /// A voice note as a Markdown file.
    static func exported(title: String, date: String, summary: String?, transcript: String?) -> String {
        var parts = ["# \(title)", date]
        if let summary, !summary.isEmpty { parts.append("## Summary\n\n\(summary)") }
        if let transcript, !transcript.isEmpty { parts.append("## Transcript\n\n\(transcript)") }
        return parts.joined(separator: "\n\n") + "\n"
    }

    static func voiceNotePrompt(transcript: String) -> String {
        """
        This is a transcript of a voice note someone recorded for themselves. Reply with exactly three short bullet points (fewer if little was said) that keep the names, numbers and dates they mentioned.
        If they said they need to do something, add a blank line and then one line per task, starting with "- [ ]" and a verb. Include a deadline only if they gave one. If there are no tasks, stop after the bullets.
        Add no title, headings or comments. The speech recogniser may have misheard words, so don't guess at a name that makes no sense.

        \(transcript)
        """
    }

    /// Markdown task boxes drawn as real ones, since the app's text view shows "- [ ]" as typed.
    static func checkboxes(_ reply: String) -> String {
        reply.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: #"(?m)^[ \t]*[-*] \[ ?\] ?"#, with: "☐ ", options: .regularExpression)
            .replacingOccurrences(of: #"(?m)^[ \t]*[-*] \[[xX]\] ?"#, with: "☑ ", options: .regularExpression)
    }

    /// The text added to the meeting's note: a Summary heading, then the AI's reply.
    static func noteSection(summary: String) -> String {
        "\n\n## Summary (recorded)\n" + summary.trimmingCharacters(in: .whitespacesAndNewlines) + "\n"
    }
}
