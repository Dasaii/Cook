import SwiftUI

/// The settings button for the navigation bar's toolbar.
struct SettingsButton: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        Button("Settings", systemImage: "gearshape.fill") {
            app.isShowingSettings = true
        }
        .tint(app.palette.label)
    }
}
