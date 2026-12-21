import SwiftUI

/// A unit that can be added to the converter, ticked once it has been.
struct MissingUnitRow: View {
    let unit: Unit
    let isLocked: Bool
    let isAdded: Bool
    let toggle: () -> Void

    var body: some View {
        Button(action: toggle) {
            HStack {
                UnitRowLabel(
                    unit: unit,
                    badgeBackground: Color(.tertiarySystemGroupedBackground),
                    badgeForeground: .secondary
                )
                .foregroundStyle(Color.primary)

                Spacer()

                if isLocked {
                    ProTag()
                } else {
                    Image(systemName: isAdded ? "checkmark.circle.fill" : "plus.circle.fill")
                        .font(.title2)
                        .symbolRenderingMode(isAdded ? .palette : .monochrome)
                        .foregroundStyle(isAdded ? AnyShapeStyle(.white) : AnyShapeStyle(.secondary), AnyShapeStyle(.tint))
                        .contentTransition(.symbolEffect(.replace))
                        .accessibilityHidden(true)
                }
            }
        }
        .accessibilityAddTraits(isAdded ? .isSelected : [])
        .accessibilityHint(isAdded ? Text("Removes this unit") : Text("Adds this unit"))
    }
}
