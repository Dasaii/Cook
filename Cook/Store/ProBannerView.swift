import SwiftUI

struct ProBannerView: View {
    var body: some View {
        HStack(spacing: 16) {
            star

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Upgrade to Cook")
                        .fontWeight(.black)
                        .shadow(radius: 1)
                    ProBadge(background: .clear, font: .body, verticalPadding: 1)
                        .glassEffect(.clear, in: .capsule)
                }

                Text("Unlock ingredients, themes and more")
                    .font(.footnote)
                    .bold()
                    .shadow(radius: 1)
            }
        }
        .fontDesign(.rounded)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background {
            AngularGradient.pro
                .overlay { AngularGradient.pro.blur(radius: 20) }
        }
        // Follows the curve of the star's tile, which sits 12 points inside it.
        .clipShape(.rect(cornerRadius: CornerRadius.card))
        .accessibilityElement(children: .combine)
    }

    /// A white glass star on a clear glass tile.
    private var star: some View {
        Color.clear
            .frame(width: 40, height: 40)
            .glassEffect(.regular.tint(.white.opacity(0.8)), in: StarShape())
            .padding(8)
            .glassEffect(.clear, in: .rect(cornerRadius: CornerRadius.large))
            .accessibilityHidden(true)
    }
}

#Preview {
    ProBannerView()
        .padding()
}
