# Step Sequencer

A Swift-based step sequencer that allows users to create rhythmic MIDI patterns in real time.

---

## Features

- 16-step sequencer grid
- Adjustable note and velocity per step
- Sends MIDI notes to connected devices using CoreMIDI
- SwiftUI interface for controlling and visualizing steps
- Utilities for parsing and formatting MIDI steps and events

---

## Project Structure

```
StepSequencer/
├── MIDI/
│   └── Sequencer.swift       # Handles sequencing and sending MIDI notes
├── Views/
│   └── StepGridView.swift    # SwiftUI view for the step grid
├── Models/
│   └── Step.swift            # Represents a single step in the sequencer
└── Utilities/
    └── MIDIParser.swift      # Helper functions for formatting MIDI data
```

---

## Usage

### 1. Initialize Sequencer
```swift
let sequencer = Sequencer()
sequencer.steps = Array(repeating: Step(note: 60, velocity: 100, isActive: false), count: 16)
sequencer.start()
```

### 2. Stop Sequencer
```swift
sequencer.stop()
```

### 3. Display Step Grid
```swift
StepGridView() // Interactive SwiftUI grid to toggle steps
```

### 4. Format Steps for Logging
```swift
let summary = MIDIParser.summarizeSteps(sequencer.steps)
print(summary)
```

---

## Roadmap

- Add support for multiple tracks and patterns
- Visual feedback for active steps during playback
- Adjustable BPM and swing
- Save and load sequences

---

## License

MIT License

Create rhythmic MIDI patterns easily with a SwiftUI step sequencer.
