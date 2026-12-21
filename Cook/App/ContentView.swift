import StoreKit
import SwiftUI

struct ContentView: View {
    @Environment(UnitData.self) private var app
    @Environment(\.requestReview) private var requestReview
    @Environment(\.accessibilityReduceMotion) private var systemReducesMotion

    @AppStorage("reviewActionCompletedCount") private var reviewActionCount = 0
    @AppStorage("lastVersionPromptedForReview") private var lastVersionPromptedForReview = ""

    @State private var releaseNotes: ReleaseNotes?

    var body: some View {
        @Bindable var app = app

        ConverterView()
            .onAppear(perform: converterAppeared)
            .fontDesign(app.theme.font)
            .sheet(isPresented: $app.isShowingSettings) {
                SettingsView()
            }
        .background { HapticFeedbackView() }
        .sheet(item: $releaseNotes, onDismiss: askForReview) { notes in
            WhatsNewView(notes: notes)
        }
        .environment(\.reducesMotion, systemReducesMotion || app.reduceMotion)
    }

    /// Shows what's new after an update, then asks for a review once that's closed. Otherwise the visit counts
    /// towards asking for one.
    private func converterAppeared() {
        if let notes = WhatsNew.takePendingNotes() {
            releaseNotes = notes
        } else {
            countReviewAction()
        }
    }

    /// Asks for a review after ten visits to the converter.
    private func countReviewAction() {
        reviewActionCount += 1
        guard reviewActionCount >= 10 else { return }
        askForReview()
    }

    /// Asks for a review, at most once per app version.
    private func askForReview() {
        let currentVersion = Bundle.main.appVersion
        guard lastVersionPromptedForReview != currentVersion else { return }

        requestReview()
        reviewActionCount = 0
        lastVersionPromptedForReview = currentVersion
    }
}

#Preview {
    ContentView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
