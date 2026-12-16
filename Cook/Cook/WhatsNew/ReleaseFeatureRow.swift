import SwiftUI

struct ReleaseFeatureRow: View {
    let feature: ReleaseFeature
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            SettingsIcon(source: .system(feature.icon), color: color)

            VStack(alignment: .leading, spacing: 2) {
                Text(feature.title)
                    .font(.headline)
                Text(feature.detail)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}
