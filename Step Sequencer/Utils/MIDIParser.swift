

import Foundation

/// MIDIParser
/// Utilities for formatting and summarizing MIDI data for the Step Sequencer project
struct MIDIParser {

    /// Converts an array of MIDI bytes to a hexadecimal string
    static func bytesToHex(_ bytes: [UInt8]) -> String {
        bytes.map { String(format: "%02X", $0) }.joined(separator: " ")
    }

    /// Summarizes an array of Step objects into a readable string
    static func summarizeSteps(_ steps: [Step]) -> String {
        steps.map { "Note: \($0.note), Velocity: \($0.velocity), Active: \($0.isActive)" }
             .joined(separator: "\n")
    }

    /// Formats an array of timestamps into a readable string
    static func formatTimestamps(_ timestamps: [TimeInterval]) -> String {
        timestamps.map { String(format: "%.3f", $0) }.joined(separator: ", ")
    }
}

// Example usage
let steps = [Step(note: 60, velocity: 100, isActive: true), Step(note: 64, velocity: 90, isActive: false)]
print(MIDIParser.summarizeSteps(steps))