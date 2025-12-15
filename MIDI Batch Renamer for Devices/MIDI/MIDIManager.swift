

import Foundation
import CoreMIDI

/// MIDIManager
/// Handles detection and listing of connected MIDI devices
final class MIDIManager {

    // List of connected MIDI device names
    var connectedDevices: [String] {
        var devices: [String] = []
        let sourceCount = MIDIGetNumberOfSources()
        for i in 0..<sourceCount {
            let endpoint = MIDIGetSource(i)
            var name: Unmanaged<CFString>?
            let status = MIDIObjectGetStringProperty(endpoint, kMIDIPropertyName, &name)
            if status == noErr, let name = name?.takeUnretainedValue() as String? {
                devices.append(name)
            }
        }
        return devices
    }

    /// Refresh device list (simply calls connectedDevices getter)
    func refreshDevices() -> [String] {
        return connectedDevices
    }
}

// Example usage
let midiManager = MIDIManager()
let devices = midiManager.connectedDevices
print("Connected MIDI devices: \(devices)")