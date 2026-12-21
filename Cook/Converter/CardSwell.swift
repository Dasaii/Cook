import SwiftUI

/// Swells the cards one after another, a moment apart, as editing starts or stops, and switches each between
/// glass and its flat look at the top of its swell, where the switch is hard to see. A card also swells on
/// its own when it's tapped.
struct CardSwell<Content: View>: View {
    let isEditing: Bool
    /// The card's place in the grid, which sets when its swell comes.
    let order: Int
    /// Changes each time the card is tapped, to swell it.
    var taps = 0
    @ViewBuilder let content: (_ isFlat: Bool) -> Content

    /// Whether the card is drawn flat. Nil until it appears, when it takes whatever the list is doing.
    @State private var isFlat: Bool?
    @State private var scale = 1.0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// When editing stops, the cards wait for their jiggle to settle before glass comes back.
    private static var settle: Double { 0.25 }
    /// Between one card's swell and the next.
    private static var stagger: Double { 0.04 }
    /// Cards beyond this many swell together, so a long list doesn't keep the wave going.
    private static var longestWait: Int { 12 }
    private static var swellScale: Double { 1.1 }
    /// How long the swell takes to reach its top.
    private static var rise: Double { 0.14 }

    var body: some View {
        content(isFlat ?? isEditing)
            .scaleEffect(scale)
            .onChange(of: taps) {
                guard !reduceMotion else { return }
                swell()
            }
            .task(id: isEditing) {
                guard let isFlat, isFlat != isEditing else {
                    // First appearance, or the swell this card was waiting for was cut short.
                    self.isFlat = isEditing
                    if scale != 1 { withAnimation(.smooth(duration: 0.3)) { scale = 1 } }
                    return
                }
                if reduceMotion {
                    switchLook()
                    return
                }

                let wait = Double(min(order, Self.longestWait)) * Self.stagger + (isEditing ? 0 : Self.settle)
                if wait > 0 {
                    try? await Task.sleep(for: .seconds(wait))
                    guard !Task.isCancelled else { return }
                }
                withAnimation(.smooth(duration: Self.rise)) { scale = Self.swellScale }
                try? await Task.sleep(for: .seconds(Self.rise))
                guard !Task.isCancelled else { return }
                switchLook()
                withAnimation(.spring(duration: 0.45, bounce: 0.35)) { scale = 1 }
            }
    }

    /// Swells the card and lets it spring back.
    private func swell() {
        withAnimation(.smooth(duration: Self.rise)) {
            scale = Self.swellScale
        } completion: {
            withAnimation(.spring(duration: 0.45, bounce: 0.35)) { scale = 1 }
        }
    }

    /// Switches in a single frame: glass can't fade, so fading the flat look in or out would leave a moment
    /// with less of either, which shows as a flash.
    private func switchLook() {
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) { isFlat = isEditing }
    }
}
