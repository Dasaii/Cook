import SwiftUI

/// A unit's badge, name and flag, as shown when editing units.
struct UnitRowLabel: View {
    let unit: Unit
    let badgeBackground: Color
    let badgeForeground: Color

    var body: some View {
        HStack(spacing: 16) {
            Text(verbatim: String(unit.symbol.prefix(2)))
                .bold()
                .frame(width: 36, height: 36)
                .foregroundStyle(badgeForeground)
                .background(badgeBackground, in: .rect(cornerRadius: CornerRadius.small))
                .accessibilityHidden(true)

            HStack {
                Text(verbatim: unit.name.localizedCapitalized)
                if unit.hasFlag {
                    Text(verbatim: unit.flagEmoji)
                }
            }
        }
        .padding(.vertical, 4)
        // Start the separator at the unit's name, past the badge and its spacing.
        .alignmentGuide(.listRowSeparatorLeading) { $0[.leading] + 52 }
    }
}
