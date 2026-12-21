import SwiftUI

/// What a finger on a card does.
enum CardPress {
    case tapped
    case held(CGPoint)
    case moved(CGPoint)
    case released
}

/// Tap, or press and hold then carry: a UIKit long press, which keeps reporting the finger after the hold,
/// and reports a touch that lifts before then as a tap.
///
/// SwiftUI's own long press and drag gestures stop a scroll view scrolling when the touch starts on them,
/// and a SwiftUI button keeps any gesture around it from recognizing while it's held, so the card handles
/// its tap here too rather than being a button.
struct CardPressGesture: UIGestureRecognizerRepresentable {
    /// Read as each touch lands, so a change takes effect on the very next touch.
    let minimumDuration: () -> Double
    /// Locations are given in window coordinates, which match SwiftUI's global coordinate space.
    let action: (CardPress) -> Void

    func makeCoordinator(converter: CoordinateSpaceConverter) -> Coordinator {
        Coordinator()
    }

    func makeUIGestureRecognizer(context: Context) -> CardPressRecognizer {
        let recognizer = CardPressRecognizer()
        // SwiftUI doesn't pass on this recognizer's changes once it's held, so listen to it directly.
        recognizer.addTarget(context.coordinator, action: #selector(Coordinator.recognizerChanged(_:)))
        configure(recognizer, context: context)
        return recognizer
    }

    func updateUIGestureRecognizer(_ recognizer: CardPressRecognizer, context: Context) {
        configure(recognizer, context: context)
    }

    private func configure(_ recognizer: CardPressRecognizer, context: Context) {
        recognizer.minimumDuration = minimumDuration
        recognizer.onTap = { action(.tapped) }
        context.coordinator.action = action
    }

    final class Coordinator: NSObject {
        var action: (CardPress) -> Void = { _ in }

        @objc func recognizerChanged(_ recognizer: CardPressRecognizer) {
            let location = recognizer.location(in: nil)
            switch recognizer.state {
            case .began: action(.held(location))
            case .changed: action(.moved(location))
            case .ended, .cancelled, .failed: action(.released)
            default: break
            }
        }
    }
}

/// A long press that asks how long to wait as each touch lands, and reports a touch that lifts before then,
/// without wandering, as a tap.
final class CardPressRecognizer: UILongPressGestureRecognizer {
    var minimumDuration: () -> Double = { 0.5 }
    var onTap: () -> Void = {}

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent) {
        // Only for a fresh touch, so a hold in progress keeps the duration it started with. Updates from
        // SwiftUI arrive too late for the first touch after a change.
        if state == .possible {
            minimumPressDuration = minimumDuration()
        }
        super.touchesBegan(touches, with: event)
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent) {
        // Still possible: not held long enough, and not moved far enough to be a scroll.
        let isTap = state == .possible
        super.touchesEnded(touches, with: event)
        if isTap { onTap() }
    }
}

/// A card being carried around the list.
struct UnitDrag {
    let unit: Unit
    /// Where the finger is, in the list's coordinate space.
    var location: CGPoint
    /// Where the finger is on the card, so the card stays put under it.
    let grabOffset: CGSize
    let size: CGSize
    /// The places in the grid, worked out when the card was picked up.
    let slots: CardSlots
    /// Set once the finger lifts, while the card settles into its place.
    var isDropping = false

    /// The centre of the carried card.
    var center: CGPoint {
        CGPoint(
            x: location.x - grabOffset.width + size.width / 2,
            y: location.y - grabOffset.height + size.height / 2
        )
    }
}

/// Where the cards and the scroll view are, kept out of view state so that scrolling, which moves every
/// card, doesn't redraw the list.
final class UnitLayout {
    var cardFrames: [UnitID: CGRect] = [:]
    /// Where the list is in the window, to turn a finger's place in the window into its place in the list.
    var listOrigin = CGPoint.zero
    /// Where the grid of cards is in the list, which changes as it scrolls.
    var gridFrame = CGRect.zero
    var scrollGeometry: ScrollGeometry?
}

/// The places cards sit in the grid, in the grid's own coordinates, which don't change as the list scrolls.
///
/// The places don't change as cards are moved between them either, so they're worked out once when a card is
/// picked up, from that card, which is under the finger and so freshly measured. Frames the other cards
/// reported can't be used: they lag behind each move, which flipped cards straight back into the places they
/// had just left, and cards scrolled out of view keep frames from wherever they last were.
struct CardSlots {
    let origin: CGPoint
    let size: CGSize
    /// From one place to the next, across and down.
    let pitch: CGSize
    let columns: Int
    let count: Int

    /// Only this inner part of a place counts as being over it, so a card moves when the finger is clearly
    /// over a new place, not as it brushes the edge of one or crosses a gap.
    private static let insetFraction = 0.2

    /// - Parameters:
    ///   - card: The frame of the card at `index`, in the grid's coordinates.
    ///   - gridWidth: The width of the grid, to tell how many columns fit.
    init(card: CGRect, index: Int, count: Int, gridWidth: Double, columnSpacing: Double, rowSpacing: Double) {
        let across = card.width + columnSpacing
        let columns = max(Int(((gridWidth + columnSpacing) / across).rounded()), 1)
        let down = card.height + rowSpacing
        self.columns = columns
        self.count = count
        size = card.size
        pitch = CGSize(width: across, height: down)
        origin = CGPoint(
            x: card.minX - Double(index % columns) * across,
            y: card.minY - Double(index / columns) * down
        )
    }

    func frame(at index: Int) -> CGRect {
        CGRect(
            origin: CGPoint(
                x: origin.x + Double(index % columns) * pitch.width,
                y: origin.y + Double(index / columns) * pitch.height
            ),
            size: size
        )
    }

    /// The place clearly under a point, if there is one.
    func index(at point: CGPoint) -> Int? {
        let column = Int(((point.x - origin.x) / pitch.width).rounded(.down))
        let row = Int(((point.y - origin.y) / pitch.height).rounded(.down))
        guard column >= 0, column < columns, row >= 0 else { return nil }
        let index = row * columns + column
        guard index < count else { return nil }
        let inner = frame(at: index).insetBy(dx: size.width * Self.insetFraction, dy: size.height * Self.insetFraction)
        return inner.contains(point) ? index : nil
    }
}
