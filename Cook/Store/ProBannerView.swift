import SwiftUI

struct ProBannerView: View {
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "star.fill")
                .font(.largeTitle)
                .padding(8)
                .background(.white.opacity(0.3), in: .rect(cornerRadius: CornerRadius.large))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Upgrade to Cook")
                    ProBadge(background: .white.opacity(0.3))
                }
                .font(.title2)
                .fontWeight(.heavy)

                Text("Unlock ingredients, themes and more")
                    .bold()
            }
            .shadow(radius: 1)
        }
        .fontDesign(.rounded)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background {
            AngularGradient.pro
                .overlay { AngularGradient.pro.blur(radius: 20) }
        }
        .clipShape(.rect(cornerRadius: CornerRadius.banner))
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ProBannerView()
        .padding()
}
