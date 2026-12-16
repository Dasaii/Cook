import SwiftUI

/// A unit that can be added to the converter.
struct MissingUnitRow: View {
    let unit: Unit
    let isLocked: Bool
    let add: () -> Void

    var body: some View {
        Button(action: add) {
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
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundStyle(Color.secondary)
                        .accessibilityHidden(true)
                }
            }
        }
        .accessibilityHint("Adds this unit")
    }
}
