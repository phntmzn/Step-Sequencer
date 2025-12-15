import Foundation

/// Step
/// Represents a single step in the sequencer grid
struct Step: Identifiable {
    let id = UUID()
    var note: UInt8      // MIDI note number
    var velocity: UInt8  // Velocity of the note
    var isActive: Bool   // Whether this step is active
}

// Example usage
let exampleStep = Step(note: 60, velocity: 100, isActive: true)
print("Step - Note: \(exampleStep.note), Velocity: \(exampleStep.velocity), Active: \(exampleStep.isActive)")
