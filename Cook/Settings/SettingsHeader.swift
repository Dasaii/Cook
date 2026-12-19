import SwiftUI

/// The app's icon, name and version.
struct SettingsHeader: View {
    @Environment(StoreKitManager.self) private var store

    var body: some View {
        VStack(spacing: 4) {
            Image(.icon)
                .resizable()
                .frame(width: 100, height: 100)
                .clipShape(.rect(cornerRadius: CornerRadius.section))
                .padding(.bottom)
                .accessibilityHidden(true)

            HStack(spacing: 4) {
                Text(verbatim: "Cook")
                if store.isPro {
                    ProBadge(background: AngularGradient.pro)
                        .foregroundStyle(.white)
                }
            }
            .font(.title2)
            .fontWeight(.heavy)

            Text("Version \(Bundle.main.appVersion)")
                .bold()
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.bottom, 20)
    }
}
