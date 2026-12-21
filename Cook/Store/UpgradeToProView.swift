import StoreKit
import SwiftUI

struct UpgradeToProView: View {
    @Environment(StoreKitManager.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.purchase) private var purchase

    @State private var isPurchasing = false
    @State private var storeError: (any Error)?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    VStack {
                        HStack(spacing: 4) {
                            Text(verbatim: "Cook")
                            ProBadge(background: .white.opacity(0.3))
                        }
                        .font(.title2)

                        Text("Unlock all features")
                            .font(.largeTitle)
                    }
                    .fontWeight(.heavy)
                    .foregroundStyle(.white)
                    .shadow(radius: 1)
                    .padding(.bottom)

                    ForEach(Benefit.all) { benefit in
                        BenefitView(benefit: benefit)
                    }

                    Button("Restore purchases", action: restorePurchases)
                        .foregroundStyle(Color.primary)
                        .padding()
                }
                .padding(.horizontal)
            }
            .background(alignment: .top) {
                AngularGradient.pro
                    .padding(-100)
                    .blur(radius: 40)
                    .frame(height: 300)
                    .ignoresSafeArea()
            }
            .safeAreaBar(edge: .bottom) {
                if let product = store.proProduct {
                    BuyButton(
                        product: product,
                        isPurchased: store.isPro,
                        isPurchasing: isPurchasing,
                        buy: { buy(product) }
                    )
                    .padding([.horizontal, .bottom])
                }
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .close) { dismiss() }
                }
            }
            .alert("Something went wrong", item: $storeError) { _ in
            } message: { error in
                Text(error.localizedDescription)
            }
        }
        .fontDesign(.rounded)
        // This sheet opens from screens with different tints.
        .tint(.primary)
        .task {
            if store.products.isEmpty {
                await store.loadProducts()
            }
        }
    }

    private func buy(_ product: Product) {
        Task {
            isPurchasing = true
            defer { isPurchasing = false }
            do {
                try await store.handle(purchase(product))
            } catch {
                storeError = error
            }
        }
    }

    private func restorePurchases() {
        Task {
            do {
                try await store.restorePurchases()
            } catch StoreKitError.userCancelled {
                // They closed the App Store sign-in, so there's nothing to report.
            } catch {
                storeError = error
            }
        }
    }
}

#Preview {
    UpgradeToProView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
