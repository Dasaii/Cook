import SwiftUI

/// A flat stand-in for a card's glass: a soft fill with a lit edge. Unlike glass, it keeps its shape when
/// turned, so it's used while the cards jiggle.
struct FlatCardBackground: View {
    let palette: CategoryPalette
    let isSelected: Bool

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: CornerRadius.card)

        ZStack {
            if isSelected {
                // The same tint the selected card's glass has.
                shape.fill(palette.selectedTint)
            } else {
                // Clear glass lightens what's behind it without washing out its colour, so add light
                // rather than laying white over the top.
                shape
                    .fill(palette.label.opacity(0.13))
                    .blendMode(.plusLighter)
            }
        }
        .overlay { GlassEdge(shape: shape, palette: palette) }
    }
}

/// The lit edge of a piece of glass, brighter at the top left, where glass catches the light.
struct GlassEdge<S: InsettableShape>: View {
    let shape: S
    let palette: CategoryPalette

    var body: some View {
        shape.strokeBorder(
            LinearGradient(
                colors: [palette.label.opacity(0.3), palette.label.opacity(0.05), palette.label.opacity(0.15)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            lineWidth: 1
        )
    }
}
