import SwiftUI

/// A Liquid Glass button that fits its label exactly, for controls with their own sizes.
///
/// The keypad and unit cards use clear glass, so the converter colour shows through and nothing has to
/// change colour when the theme changes. Tinted glass marks whatever is selected.
///
/// With no glass, the label is drawn plainly, outside any glass layer. Glass doesn't turn as one solid piece
/// under a rotation, and neither does anything drawn inside it, so rotated controls go without.
struct GlassControlStyle<S: Shape>: ButtonStyle {
    let glass: Glass?
    let shape: S

    func makeBody(configuration: Configuration) -> some View {
        configuration.label.glassControl(glass, in: shape)
    }
}

extension View {
    /// The glass control look, for a view that handles its own touches rather than being a button.
    @ViewBuilder
    func glassControl(_ glass: Glass?, in shape: some Shape) -> some View {
        if let glass {
            contentShape(shape)
                // Interactive glass scales and shimmers when touched, so no press animation is needed.
                .glassEffect(glass.interactive(), in: shape)
        } else {
            contentShape(shape)
        }
    }
}

extension ButtonStyle {
    static func glassControl<S: Shape>(_ glass: Glass? = .regular, in shape: S) -> Self where Self == GlassControlStyle<S> {
        GlassControlStyle(glass: glass, shape: shape)
    }
}
