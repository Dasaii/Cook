import SwiftUI

struct BenefitView: View {
    let benefit: Benefit

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: benefit.icon)
                .font(.title2)
                .bold()
                .frame(width: 48, height: 48)
                .glassEffect(.clear, in: .rect(cornerRadius: CornerRadius.large))
                .accessibilityHidden(true)

            VStack(alignment: .leading) {
                Text(benefit.title)
                    .font(.headline)
                Text(benefit.detail)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        // Follows the curve of the icon's tile, which sits 12 points inside it.
        .background(.ultraThinMaterial, in: .rect(cornerRadius: CornerRadius.card))
        .accessibilityElement(children: .combine)
    }
}
