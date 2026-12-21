import SwiftUI

/// A new page colour spreading out from a point, as a soft-edged circle, until it covers the screen.
struct ColourSpread: Identifiable, Equatable {
    let id = UUID()
    let colour: Color
    /// Where it starts, in global coordinates.
    let origin: CGPoint
    let start: Date
    /// How big the circle grows: past the farthest corner of the screen, soft edge and all.
    let endRadius: Double

    static let duration = 0.75
    /// How wide the circle's soft edge is.
    static let feather = 240.0

    /// The circle's radius at a moment, to its solid part.
    func radius(at date: Date) -> Double {
        let progress = min(max(date.timeIntervalSince(start) / Self.duration, 0), 1)
        // Quick to start and gentle to finish, as if it's pushing outwards and easing off.
        let eased = 1 - pow(1 - progress, 3)
        return eased * endRadius
    }

    func isFinished(at date: Date) -> Bool {
        date.timeIntervalSince(start) >= Self.duration
    }

    /// A spread from `origin` that covers a screen of `bounds`.
    init(colour: Color, origin: CGPoint, bounds: CGRect, start: Date = .now) {
        self.colour = colour
        self.origin = origin
        self.start = start
        let corners = [
            CGPoint(x: bounds.minX, y: bounds.minY), CGPoint(x: bounds.maxX, y: bounds.minY),
            CGPoint(x: bounds.minX, y: bounds.maxY), CGPoint(x: bounds.maxX, y: bounds.maxY),
        ]
        let farthest = corners.map { hypot($0.x - origin.x, $0.y - origin.y) }.max() ?? 0
        endRadius = farthest + Self.feather
    }
}

/// The page colour, with any new colours still spreading over it.
struct PageColour: Equatable {
    /// The colour underneath, which a spread becomes once it has covered the screen.
    var base: Color
    /// Newest last, so each spreads over the ones before it.
    var spreads: [ColourSpread] = []
}

extension EnvironmentValues {
    @Entry var pageColour = PageColour(base: .clear)
}

/// Fills its space with the page colour, spreads included. Every fill on the screen times its spreads by the
/// clock, from the same global origin, so the background and the keypad's tint move exactly together.
struct PageColourFill: View {
    @Environment(\.pageColour) private var pageColour
    /// Where this fill is on the screen, to place spreads given in global coordinates.
    @State private var globalOrigin = CGPoint.zero

    var body: some View {
        ZStack {
            // A view, so it can fade when the colour changes without spreading.
            pageColour.base
            if !pageColour.spreads.isEmpty {
                TimelineView(.animation) { timeline in
                    // Drawn into the fill's own bounds, however big the circles get: a view the size of a
                    // circle would be bigger than the screen can draw in one layer, and would blank the glass
                    // over it.
                    Canvas { context, size in
                        let bounds = Path(CGRect(origin: .zero, size: size))
                        for spread in pageColour.spreads {
                            context.fill(bounds, with: shading(for: spread, at: timeline.date))
                        }
                    }
                }
                .allowsHitTesting(false)
            }
        }
        // One layer, so a blend mode applied to the fill blends it once, not each colour in turn.
        .compositingGroup()
        .onGeometryChange(for: CGPoint.self) { $0.frame(in: .global).origin } action: { origin in
            globalOrigin = origin
        }
    }

    /// A soft-edged circle: solid in the middle, fading to nothing across its edge. A gradient rather than a
    /// blur, which would be costly at this size and smudge the colour beneath.
    private func shading(for spread: ColourSpread, at date: Date) -> GraphicsContext.Shading {
        let solid = spread.radius(at: date)
        let outer = solid + ColourSpread.feather
        let centre = CGPoint(x: spread.origin.x - globalOrigin.x, y: spread.origin.y - globalOrigin.y)
        // Easing in and out across the edge, so it has no hard line where the fade starts or ends.
        let edge = stride(from: 0.0, through: 1.0, by: 0.125).map { step in
            let opacity = 1 - step * step * (3 - 2 * step)
            return Gradient.Stop(
                color: spread.colour.opacity(opacity),
                location: (solid + step * ColourSpread.feather) / outer
            )
        }
        return .radialGradient(
            Gradient(stops: [.init(color: spread.colour, location: 0)] + edge),
            center: centre,
            startRadius: 0,
            endRadius: outer
        )
    }
}
