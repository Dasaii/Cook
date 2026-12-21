import SwiftUI

/// The theme colours for the converter.
struct CategoryPalette: Equatable {
    let background: Color
    let selectedBackground: Color
    let selectedOpacity: Double
    let selectedTint: Color
    let selectedLabel: Color
    let label: Color
    let secondaryLabel: Color
    let tint: Color

    /// - Parameter position: The selected unit's position, which picks its colour. Themes with one colour ignore it.
    init(theme: Theme, position: Int) {
        background = Self.color(at: position, in: theme.background)
        selectedBackground = Self.color(at: position, in: theme.selectedUnitBackground)
        selectedOpacity = theme.selectedUnitOpacity
        selectedTint = selectedBackground.opacity(theme.selectedUnitTintOpacity)
        label = theme.label
        selectedLabel = theme.selectedUnitLabel ?? background
        secondaryLabel = theme.secondaryLabel
        tint = Self.color(at: position, in: theme.tint)
    }

    private static func color(at position: Int, in colors: [Color]) -> Color {
        colors[position % colors.count]
    }
}
