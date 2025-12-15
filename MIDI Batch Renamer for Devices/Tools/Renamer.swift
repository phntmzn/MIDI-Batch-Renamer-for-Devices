

import Foundation

/// Renamer
/// Handles renaming MIDI devices in a list
struct Renamer {

    /// Rename a device in the list
    /// - Parameters:
    ///   - devices: Array of device names
    ///   - oldName: Current name of the device
    ///   - newName: New name to assign
    /// - Returns: Updated array with the device renamed
    func renameDevice(in devices: [String], oldName: String, newName: String) -> [String] {
        var updatedDevices = devices
        if let index = updatedDevices.firstIndex(of: oldName) {
            updatedDevices[index] = newName
        }
        return updatedDevices
    }
}

// Example usage
let devices = ["MIDI Keyboard", "Synth A", "Drum Machine"]
let renamer = Renamer()
let updated = renamer.renameDevice(in: devices, oldName: "Synth A", newName: "Synth B")
print(updated) // ["MIDI Keyboard", "Synth B", "Drum Machine"]