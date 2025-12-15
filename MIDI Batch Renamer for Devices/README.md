# MIDI Batch Renamer for Devices

A Swift-based tool to rename multiple MIDI devices efficiently. This project allows you to scan connected MIDI devices, apply batch renaming, and manage device names for easier workflow.

---

## Features

- 🔹 Scan all connected MIDI devices
- 🔹 Rename multiple devices in batch
- 🔹 Simple SwiftUI interface for device management
- 🔹 Cross-platform MIDI support using CoreMIDI

---

## Project Structure

```
MIDI Batch Renamer for Devices/
├── MIDI/
│   └── MIDIManager.swift       # Handles MIDI device detection
├── Tools/
│   └── Renamer.swift           # Batch renaming logic
└── Views/
    └── DeviceListView.swift    # SwiftUI interface for renaming devices
```

---

## Usage

### 1. Scan Devices
```swift
let midiManager = MIDIManager()
let devices = midiManager.connectedDevices
print(devices)
```

### 2. Rename Devices
```swift
let renamer = Renamer()
let updatedDevices = renamer.renameDevice(in: devices, oldName: "Old Device", newName: "New Device")
```

### 3. SwiftUI Interface
```swift
DeviceListView() // Visual list to rename MIDI devices interactively
```

---

## Roadmap

- Bulk rename presets
- Auto-detect device changes
- Export and import device name configurations

---

## License

MIT License

Batch rename and manage MIDI devices with ease.
