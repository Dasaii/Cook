import SwiftUI

/// The trailing toolbar button: opens settings, and adds units while editing.
struct SettingsButton: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        let isEditing = app.isEditingUnits

        // A plain toolbar button, so the system can move it to the side on dual-screen devices. One button
        // whose symbol changes, so its glass stays put and the symbol morphs.
        Button {
            if isEditing {
                app.isShowingAddUnits = true
            } else {
                app.isShowingSettings = true
            }
        } label: {
            Image(systemName: isEditing ? "plus" : "gearshape.fill")
                .contentTransition(.symbolEffect(.replace.magic(fallback: .downUp.byLayer)))
        }
        .accessibilityLabel(isEditing ? Text("Add units") : Text("Settings"))
        .tint(app.palette.label)
    }
}
