import SwiftUI

/// Introduces what's new in a version, shown once after updating.
struct WhatsNewView: View {
    @Environment(\.dismiss) private var dismiss

    let notes: ReleaseNotes

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 4) {
                    Text("What's new")
                        .font(.largeTitle)
                        .fontWeight(.heavy)
                        .accessibilityAddTraits(.isHeader)
                    Text("Version \(notes.version)")
                        .bold()
                        .foregroundStyle(.secondary)
                }

                SettingsCard {
                    ForEach(notes.features.enumerated(), id: \.element.id) { index, feature in
                        ReleaseFeatureRow(feature: feature, color: Color.rainbow[index % Color.rainbow.count])
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 32)
        }
        .background(Color(.systemGroupedBackground))
        .safeAreaBar(edge: .bottom) {
            Button(action: close) {
                Text("Continue")
                    .font(.title3)
                    .fontWeight(.heavy)
                    .foregroundStyle(Color(.systemBackground))
                    .frame(maxWidth: .infinity, minHeight: 28)
                    .padding()
            }
            .buttonStyle(.glassControl(.regular.tint(.primary), in: .rect(cornerRadius: CornerRadius.section)))
            .keyboardShortcut(.defaultAction)
            .padding([.horizontal, .bottom])
        }
        .fontDesign(.rounded)
    }

    private func close() {
        dismiss()
    }
}

#Preview {
    WhatsNewView(notes: ReleaseNotes.all[0])
}
