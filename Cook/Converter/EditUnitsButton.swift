import SwiftUI

/// The leading toolbar button: starts editing the units, and becomes Done while editing.
struct EditUnitsButton: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        let isEditing = app.isEditingUnits

        // A toolbar button, so the system can move it to the side on dual-screen devices. One button whose
        // symbol changes, so the symbol morphs.
        Button {
            app.setEditingUnits(!isEditing)
        } label: {
            Image(systemName: isEditing ? "checkmark" : "pencil")
                .contentTransition(.symbolEffect(.replace.magic(fallback: .downUp.byLayer)))
                // On Done's white glass, the converter's colour.
                .foregroundStyle(isEditing ? app.palette.background : app.palette.label)
        }
        .accessibilityLabel(isEditing ? Text("Done") : Text("Edit units"))
        .modifier(DoneButtonStyle(isProminent: isEditing))
        .tint(isEditing ? .white : app.palette.label)
    }
}

/// Done is white, tinted glass, the way a primary button is, so it's clear how to stop editing.
private struct DoneButtonStyle: ViewModifier {
    let isProminent: Bool

    func body(content: Content) -> some View {
        if isProminent {
            content.buttonStyle(.glassProminent)
        } else {
            content
        }
    }
}
