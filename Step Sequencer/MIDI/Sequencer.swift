import Foundation
import CoreMIDI

/// Sequencer
/// Handles timing and sending MIDI notes for a step sequencer
final class Sequencer {

    private var midiClient = MIDIClientRef()
    private var outputPort = MIDIPortRef()
    var steps: [Step] = []
    var bpm: Double = 120
    private var timer: Timer?

    init() {
        MIDIClientCreate("StepSequencerClient" as CFString, nil, nil, &midiClient)
        MIDIOutputPortCreate(midiClient, "OutputPort" as CFString, &outputPort)
    }

    /// Start the sequencer
    func start() {
        let interval = 60.0 / bpm / 4 // 16th notes
        timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in
            self?.playStep()
        }
    }

    /// Stop the sequencer
    func stop() {
        timer?.invalidate()
        timer = nil
    }

    /// Play all active steps
    private func playStep() {
        for step in steps where step.isActive {
            sendNote(note: step.note, velocity: step.velocity, channel: 0)
        }
    }

    /// Send a MIDI note
    private func sendNote(note: UInt8, velocity: UInt8, channel: UInt8) {
        var packet = MIDIPacket()
        packet.timeStamp = 0
        packet.length = 3
        packet.data.0 = 0x90 | channel // Note On
        packet.data.1 = note
        packet.data.2 = velocity

        var packetList = MIDIPacketList(numPackets: 1, packet: packet)
        let destination = MIDIGetDestination(0)
        MIDISend(outputPort, destination, &packetList)
    }
}
