import SwiftUI

/// The button in the navigation bar's toolbar for editing the units.
struct EditUnitsButton: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        // A plain toolbar button, so the system can move it to the side on dual-screen devices.
        Button("Edit units", systemImage: "pencil") {
            app.isShowingEditor = true
        }
        .tint(app.palette.label)
    }
}
