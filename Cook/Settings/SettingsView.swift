import SwiftUI

struct SettingsView: View {
    @Environment(UnitData.self) private var app
    @Environment(StoreKitManager.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL

    @State private var isShowingUpgrade = false
    #if DEBUG
    @State private var previewedNotes: ReleaseNotes?
    #endif

    var body: some View {
        @Bindable var app = app

        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    SettingsHeader()

                    if !store.isPro {
                        Button(action: showUpgrade) {
                            ProBannerView()
                        }
                        .buttonStyle(.bounce)
                    }

                    ThemePicker(showUpgrade: showUpgrade)

                    SettingsCard {
                        SettingsToggle(
                            title: "Grid view",
                            icon: app.isGridView ? "rectangle.grid.2x2.fill" : "rectangle.grid.1x2.fill",
                            color: Color.rainbow[1],
                            isOn: $app.isGridView
                        )
                        SettingsToggle(
                            title: "Reduce haptics",
                            icon: "waveform.path",
                            color: Color.rainbow[2],
                            isOn: $app.reduceHaptics
                        )
                        SettingsToggle(
                            title: "Reduce motion",
                            icon: "figure.walk.motion",
                            color: Color.rainbow[3],
                            isOn: $app.reduceMotion
                        )
                    }

                    Text("Support us")
                        .bold()
                        .foregroundStyle(.secondary)
                        .padding([.horizontal, .top])
                        .accessibilityAddTraits(.isHeader)

                    SettingsCard {
                        Button(action: writeReview) {
                            SettingsRow(title: "Rate app", icon: .system("star.fill"), color: Color.rainbow[4])
                        }
                        Link(destination: .feedbackForm) {
                            SettingsRow(title: "Send feedback", icon: .system("envelope.fill"), color: Color.rainbow[5])
                        }
                        Link(destination: .twitter) {
                            SettingsRow(title: "Follow on Twitter", icon: .asset(.twitter), color: Color.rainbow[6])
                        }
                        Link(destination: .website) {
                            SettingsRow(title: "Made by David Stribling", icon: .system("globe"), color: Color.rainbow[0])
                        }
                    }

                    #if DEBUG
                    // Only in development builds, for checking the notes without having to update the app.
                    SettingsCard {
                        Button(action: previewNotes) {
                            SettingsRow(title: "Preview what's new", icon: .system("sparkles"), color: Color.rainbow[0])
                        }
                    }
                    .sheet(item: $previewedNotes) { notes in
                        WhatsNewView(notes: notes)
                    }
                    #endif
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .close) { dismiss() }
                        .tint(.primary)
                }
            }
            .sheet(isPresented: $isShowingUpgrade) {
                UpgradeToProView()
            }
        }
        .tint(Color.rainbow[3])
    }

    private func showUpgrade() {
        isShowingUpgrade = true
    }

    #if DEBUG
    private func previewNotes() {
        previewedNotes = ReleaseNotes.all.first
    }
    #endif

    private func writeReview() {
        openURL(.writeReview)
    }
}

#Preview {
    SettingsView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
