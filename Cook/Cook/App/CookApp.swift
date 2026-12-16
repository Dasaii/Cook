import SwiftUI

@main
struct CookApp: App {
    @State private var app: UnitData
    @State private var store: StoreKitManager

    init() {
        // This has to come first, as it tells new installs from updates by what's already saved.
        WhatsNew.noteLaunch()

        _app = State(initialValue: UnitData())
        _store = State(initialValue: StoreKitManager())
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(app)
                .environment(store)
                .task { await store.start() }
        }
    }
}
