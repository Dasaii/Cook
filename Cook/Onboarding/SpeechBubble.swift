import SwiftUI

/// A hint whose tail points at the control it describes.
struct SpeechBubble: View {
    @Environment(UnitData.self) private var app
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isBouncing = false

    let text: LocalizedStringResource
    /// Where the tail points, measured from the bubble's leading edge.
    var tailPosition = 0.0

    var body: some View {
        let palette = app.palette

        Text(text)
            .bold()
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .foregroundStyle(palette.background)
            .background(palette.label, in: .rect(cornerRadius: CornerRadius.medium))
            .overlay(alignment: .bottomLeading) {
                SpeechBubbleTail()
                    .fill(palette.label)
                    .frame(width: 30, height: 15)
                    .offset(x: tailPosition - 15, y: 14)
            }
            .shadow(radius: 20)
            .offset(y: isBouncing ? 8 : 0)
            .animation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true), value: isBouncing)
            .onAppear { isBouncing = !reduceMotion }
    }
}
