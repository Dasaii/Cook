import SwiftUI

/// The calculator keys. The rows are wider than the screen and slide sideways to reveal the operators.
struct KeypadView: View {
    /// Also limits the input bar above, so that the two line up on wide screens.
    static let maximumWidth = 560.0
    private static let spacing = 16.0

    @Environment(UnitData.self) private var app
    @GestureState private var isSwiping = false
    /// Stays true until just after a swipe ends, so that lifting the finger doesn't also press a key.
    @State private var ignoresTaps = false
    @State private var width = 0.0
    /// How far the rows have been dragged sideways, so that they follow the finger.
    @State private var dragOffset = 0.0

    /// Four keys and their spacing fit across the keypad, inset from its edges.
    private var keyWidth: Double {
        max(width / 4 - 20, 0)
    }

    private var rowOffset: Double {
        let distance = keyWidth / 2 + Self.spacing / 2
        let resting = app.isShowingOperators ? -distance : distance
        let proposed = resting + dragOffset
        // Resist dragging past either end.
        if proposed > distance { return distance + (proposed - distance) * 0.2 }
        if proposed < -distance { return -distance + (proposed + distance) * 0.2 }
        return proposed
    }

    var body: some View {
        // Render the keys' glass together, with a spacing small enough that neighbours never merge.
        GlassEffectContainer(spacing: 0) {
            VStack(spacing: Self.spacing) {
                ForEach(KeypadLayout.rows.enumerated(), id: \.offset) { _, row in
                    HStack(spacing: Self.spacing) {
                        ForEach(row) { key in
                            KeyButton(
                                key: key,
                                width: key.isWide ? keyWidth * 2 + Self.spacing : keyWidth,
                                labelOffset: key.isWide ? -(keyWidth + Self.spacing) / 2 : 0,
                                ignoresTaps: ignoresTaps
                            )
                        }
                    }
                }
            }
        }
        .offset(x: rowOffset)
        .containerRelativeFrame(.horizontal) { length, _ in
            min(length, Self.maximumWidth)
        }
        .mask {
            // Hide the column that is off to one side, softening the edges and leaving room
            // above and below so that the glass shadows aren't cut off.
            HStack(spacing: 0) {
                LinearGradient(colors: [.clear, .black], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 12)
                Rectangle()
                LinearGradient(colors: [.black, .clear], startPoint: .leading, endPoint: .trailing)
                    .frame(width: 12)
            }
            .padding(.vertical, -60)
        }
        .onGeometryChange(for: Double.self) { proxy in
            proxy.size.width
        } action: { newWidth in
            width = newWidth
        }
        .simultaneousGesture(
            DragGesture(minimumDistance: 10, coordinateSpace: .global)
                .updating($isSwiping) { _, isSwiping, _ in isSwiping = true }
                .onChanged { value in
                    dragOffset = value.translation.width
                }
                .onEnded { value in
                    showOperators(afterSwiping: value.translation.width, projected: value.predictedEndTranslation.width)
                }
        )
        .onChange(of: isSwiping) {
            if isSwiping {
                ignoresTaps = true
            } else {
                Task { ignoresTaps = false }
            }
        }
    }

    private func showOperators(afterSwiping distance: Double, projected: Double) {
        withAnimation(.smooth(duration: 0.35)) {
            dragOffset = 0
            // Only horizontal swipes count; a flick or a long enough drag switches sides.
            if abs(distance) > 40 || abs(projected) > 100 {
                app.isShowingOperators = (abs(distance) > 40 ? distance : projected) < 0
            }
        }
    }
}
