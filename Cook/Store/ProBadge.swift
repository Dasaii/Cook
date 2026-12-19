import SwiftUI

/// The "Pro" capsule shown beside the app's name.
struct ProBadge<Background: ShapeStyle>: View {
    let background: Background

    var body: some View {
        Text(verbatim: "Pro")
            .font(.title3)
            .fontWeight(.black)
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(background, in: .capsule)
    }
}
