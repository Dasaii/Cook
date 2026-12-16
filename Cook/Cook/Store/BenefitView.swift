import SwiftUI

struct BenefitView: View {
    let benefit: Benefit

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: benefit.icon)
                .font(.title2)
                .bold()
                .frame(width: 44, height: 44)
                .padding(8)
                .background(Color(.systemBackground).opacity(0.5), in: .rect(cornerRadius: CornerRadius.large))
                .accessibilityHidden(true)

            VStack(alignment: .leading) {
                Text(benefit.title)
                    .font(.headline)
                Text(benefit.detail)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.ultraThinMaterial, in: .rect(cornerRadius: CornerRadius.banner))
        .accessibilityElement(children: .combine)
    }
}
