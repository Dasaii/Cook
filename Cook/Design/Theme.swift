import SwiftUI

/// The app's colours and typeface. Colour lists are indexed by the selected unit's position.
struct Theme {
    let background: [Color]
    let label: Color
    let secondaryLabel: Color
    let selectedUnitBackground: [Color]
    let tint: [Color]
    let font: Font.Design

    static let bright = Theme(
        background: Color.rainbow,
        label: .white,
        secondaryLabel: .white.opacity(0.6),
        selectedUnitBackground: [.white],
        tint: Color.rainbow,
        font: .rounded
    )

    static let subtle = Theme(
        background: [Color(.systemGroupedBackground)],
        label: .primary,
        secondaryLabel: .secondary,
        selectedUnitBackground: Color.rainbow,
        tint: Color.rainbow,
        font: .rounded
    )

    static let system = Theme(
        background: [Color(.systemGroupedBackground)],
        label: .primary,
        secondaryLabel: .secondary,
        selectedUnitBackground: [.primary],
        tint: [.primary],
        font: .default
    )

    static func named(_ name: ThemeName) -> Theme {
        switch name {
        case .bright: .bright
        case .subtle: .subtle
        case .system: .system
        }
    }
}
