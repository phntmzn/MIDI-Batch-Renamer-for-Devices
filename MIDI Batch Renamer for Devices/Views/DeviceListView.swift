import SwiftUI

struct DeviceListView: View {

    @State private var devices: [String] = ["MIDI Keyboard", "Synth A", "Synth B"]
    @State private var editingDevice: String? = nil
    private let renamer = Renamer()

    var body: some View {
        VStack(alignment: .leading) {
            Text("Connected MIDI Devices")
                .font(.title2)
                .bold()
                .padding(.bottom, 10)

            List {
                ForEach(devices, id: \ .self) { device in
                    HStack {
                        if editingDevice == device {
                            TextField("New Name", text: Binding(
                                get: { device },
                                set: { newName in
                                    devices = renamer.renameDevice(in: devices, oldName: device, newName: newName)
                                    editingDevice = nil
                                }
                            ))
                        } else {
                            Text(device)
                            Spacer()
                            Button(action: {
                                editingDevice = device
                            }) {
                                Image(systemName: "pencil.circle.fill")
                                    .foregroundColor(.orange)
                            }
                        }
                    }
                    .padding(.vertical, 5)
                }
            }
        }
        .padding()
    }
}

struct DeviceListView_Previews: PreviewProvider {
    static var previews: some View {
        DeviceListView()
    }
}
