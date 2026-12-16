import Observation
import StoreKit

/// Loads the app's products and tracks what the user owns.
@MainActor @Observable
final class StoreKitManager {
    /// The Cook Pro product that every version of the app has sold, so never change it.
    static let proProductID = "cookpro"
    /// Remembers on this device that the user has Pro. The original version of the app (1.x) saved it too when
    /// someone bought Pro, so existing customers keep Pro even before StoreKit has answered. Never rename it.
    private static let isProKey = "isPro"

    @ObservationIgnored private let defaults: UserDefaults

    private(set) var products: [Product] = []

    /// Whether the user has Cook Pro.
    ///
    /// Starts with the last known answer, so nothing locks while StoreKit loads.
    private(set) var isPro: Bool {
        didSet { defaults.set(isPro, forKey: Self.isProKey) }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        isPro = defaults.bool(forKey: Self.isProKey)
    }

    var proProduct: Product? {
        products.first { $0.id == Self.proProductID }
    }

    /// Checks for a purchase and loads the store, then listens for purchases made elsewhere until the task is cancelled.
    func start() async {
        await refreshPurchase()
        await loadProducts()

        for await update in StoreKit.Transaction.updates {
            guard case .verified(let transaction) = update else { continue }
            await refreshPurchase()
            await transaction.finish()
        }
    }

    func loadProducts() async {
        do {
            products = try await Product.products(for: [Self.proProductID])
        } catch {
            // Leave the list empty; the upgrade screen tries again when it opens.
        }
    }

    /// Handles the result of a purchase made through SwiftUI's `purchase` action.
    func handle(_ result: Product.PurchaseResult) async throws {
        switch result {
        case .success(.verified(let transaction)):
            await refreshPurchase()
            await transaction.finish()
        case .success(.unverified):
            throw StoreError.failedVerification
        case .userCancelled, .pending:
            break
        @unknown default:
            break
        }
    }

    func restorePurchases() async throws {
        try await AppStore.sync()
        await refreshPurchase()
        if !isPro { throw StoreError.nothingToRestore }
    }

    /// Pro is for life, so only a refund or similar takes it away. StoreKit finding nothing isn't enough, because
    /// that also happens when the user is signed out of the App Store or using a different account. This also
    /// means someone who bought Pro in version 1.x keeps it if StoreKit can't be reached.
    private func refreshPurchase() async {
        if await hasEntitlement() {
            isPro = true
        } else if await wasRevoked() {
            isPro = false
        }
    }

    /// Whether StoreKit says the user owns Pro now. This works offline, and doesn't need the products to have loaded.
    private func hasEntitlement() async -> Bool {
        for await entitlement in StoreKit.Transaction.currentEntitlements {
            if case .verified(let transaction) = entitlement,
               transaction.productID == Self.proProductID,
               transaction.revocationDate == nil {
                return true
            }
        }
        return false
    }

    /// Whether the user's purchase was refunded, or is no longer shared with them by their family.
    private func wasRevoked() async -> Bool {
        guard case .verified(let transaction) = await StoreKit.Transaction.latest(for: Self.proProductID) else {
            return false
        }
        return transaction.revocationDate != nil
    }
}
