import SwiftUI

/// The minus badge on a card's top-left corner while the units are being edited.
///
/// It turns with its card, so like the card it's drawn flat rather than in glass, which changes shape and
/// size as it moves. It's solid, so the card's edge doesn't show through it.
struct RemoveUnitButton: View {
    let unit: Unit
    let palette: CategoryPalette
    let remove: () -> Void

    @Environment(\.self) private var environment

    var body: some View {
        Button(action: remove) {
            Image(systemName: "minus")
                .font(.system(size: 13, weight: .heavy))
                .foregroundStyle(palette.label)
                .frame(width: 26, height: 26)
                .background {
                    Circle()
                        .fill(fill)
                        .overlay { GlassEdge(shape: Circle(), palette: palette) }
                }
                // A larger target than the badge, without making it look bigger.
                .padding(8)
                .contentShape(.circle)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text("Remove \(unit.name)"))
    }

    /// The colour a flat card is: the background with light added, as the cards' fill does with its
    /// plus-lighter blend. Worked out rather than blended, so the badge is solid and the card's edge doesn't
    /// show through it.
    private var fill: Color {
        let background = palette.background.resolve(in: environment)
        let light = palette.label.resolve(in: environment)
        let amount: Float = 0.13 * light.opacity
        return Color(
            .sRGB,
            red: Double(min(background.red + light.red * amount, 1)),
            green: Double(min(background.green + light.green * amount, 1)),
            blue: Double(min(background.blue + light.blue * amount, 1))
        )
    }
}
