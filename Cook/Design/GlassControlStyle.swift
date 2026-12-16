import SwiftUI

/// A Liquid Glass button that fits its label exactly, for controls with their own sizes.
///
/// The keypad and unit cards use clear glass, so the converter colour shows through and nothing has to
/// change colour when the theme changes. Tinted glass marks whatever is selected.
struct GlassControlStyle<S: Shape>: ButtonStyle {
    let glass: Glass
    let shape: S

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .contentShape(shape)
            // Interactive glass scales and shimmers when touched, so no press animation is needed.
            .glassEffect(glass.interactive(), in: shape)
    }
}

extension ButtonStyle {
    static func glassControl<S: Shape>(_ glass: Glass = .regular, in shape: S) -> Self where Self == GlassControlStyle<S> {
        GlassControlStyle(glass: glass, shape: shape)
    }
}
