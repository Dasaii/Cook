import SwiftUI

/// The bar pinned to the bottom of the converter: the current value, with the keypad below it.
struct KeyboardView: View {
    private static let collapseDistance = 80.0

    @Environment(UnitData.self) private var app
    @State private var hasAppeared = false
    @State private var dragOffset = 0.0

    var body: some View {
        VStack(spacing: 16) {
            InputView()
                .padding(.horizontal)
                .frame(maxWidth: KeypadView.maximumWidth)
                // Keep the whole width of the screen draggable.
                .frame(maxWidth: .infinity)
                .contentShape(.rect)
                .gesture(
                    DragGesture(coordinateSpace: .global)
                        .onChanged(dragChanged)
                        .onEnded(dragEnded)
                )

            if hasAppeared && app.isKeypadExpanded {
                KeypadView()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .padding(.top, 8)
        .frame(maxWidth: .infinity)
        // The keys are already large, and growing further would hide the results above.
        .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
        .offset(y: dragOffset)
        .background(alignment: .top) {
            // Taller than any drag or the bottom safe area, so the edge never shows underneath.
            // A plain blur, so the units scrolling behind show through softly in the palette's own colour,
            // looking the same whatever the system's glass settings.
            BackdropBlur()
                .overlay {
                    // The blur boosts saturation; this sets the hue and saturation back to the palette's
                    // exactly, keeping only the blur's light and dark.
                    app.palette.background
                        .blendMode(.color)
                        .animation(.unitSlow, value: app.palette)
                }
                .compositingGroup()
                // The white keys and text lighten the blur, so deepen it a little. Multiplying the palette
                // colour by itself darkens it and pushes it further from grey, where black would dull it.
                .overlay {
                    app.palette.background
                        .opacity(0.3)
                        .blendMode(.multiply)
                        .animation(.unitSlow, value: app.palette)
                }
                .overlay(alignment: .top) {
                    // A thin highlight where the glass meets the units, like the lit edge of a pane.
                    Rectangle()
                        .fill(.white.opacity(0.4))
                        .frame(height: 1)
                }
                // Reach the edges of the screen, even where a side safe area holds the keys back.
                .ignoresSafeArea(.container, edges: .horizontal)
                .frame(height: 2000)
                .offset(y: dragOffset)
        }
        .accessibilityElement(children: .contain)
        .accessibilityActions {
            Button(app.isKeypadExpanded ? "Hide keypad" : "Show keypad") {
                app.setKeypadExpanded(!app.isKeypadExpanded)
            }
        }
        .onAppear {
            withAnimation(.unitSpring) { hasAppeared = true }
        }
    }

    /// Follows a downward drag while the keypad is open; resists movement in every other direction.
    private func dragChanged(_ value: DragGesture.Value) {
        let distance = value.translation.height
        dragOffset = app.isKeypadExpanded && distance > 0 ? distance : distance * 0.1
    }

    private func dragEnded(_ value: DragGesture.Value) {
        let distance = value.translation.height
        // Judge by where the drag was heading, so that a quick flick counts as well as a long drag.
        let projected = value.predictedEndTranslation.height
        withAnimation(.smooth(duration: 0.35)) {
            dragOffset = 0
            if abs(distance) > Self.collapseDistance || abs(projected) > Self.collapseDistance * 2 {
                app.isKeypadExpanded = distance < 0
            }
        }
    }
}
