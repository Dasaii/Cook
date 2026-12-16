import SwiftUI

/// The settings button for the navigation bar's toolbar.
struct SettingsButton: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        // A plain toolbar button, so the system can move it to the side on dual-screen devices.
        Button("Settings", systemImage: "gearshape.fill") {
            app.isShowingSettings = true
        }
        .tint(app.palette.label)
    }
}
