import SwiftUI

/// The "Pro" capsule shown beside the app's name.
struct ProBadge<Background: ShapeStyle>: View {
    let background: Background
    var font = Font.title3
    var verticalPadding = 4.0

    var body: some View {
        Text(verbatim: "Pro")
            .font(font)
            .fontWeight(.black)
            .padding(.horizontal, 12)
            .padding(.vertical, verticalPadding)
            .background(background, in: .capsule)
    }
}
