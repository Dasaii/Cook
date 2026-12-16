import SwiftUI

/// The theme colours for the converter.
struct CategoryPalette: Equatable {
    let background: Color
    let selectedBackground: Color
    let label: Color
    let secondaryLabel: Color
    let tint: Color

    /// - Parameter position: The selected unit's position, which picks its colour. Themes with one colour ignore it.
    init(theme: Theme, position: Int) {
        background = Self.color(at: position, in: theme.background)
        selectedBackground = Self.color(at: position, in: theme.selectedUnitBackground)
        label = theme.label
        secondaryLabel = theme.secondaryLabel
        tint = Self.color(at: position, in: theme.tint)
    }

    private static func color(at position: Int, in colors: [Color]) -> Color {
        colors[position % colors.count]
    }
}
