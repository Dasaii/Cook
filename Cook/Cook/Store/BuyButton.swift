import StoreKit
import SwiftUI

struct BuyButton: View {
    let product: Product
    let isPurchased: Bool
    let isPurchasing: Bool
    let buy: () -> Void

    var body: some View {
        Button(action: buy) {
            ZStack {
                if isPurchased {
                    Text("Thank you 🤗")
                } else if isPurchasing {
                    ProgressView()
                        .tint(Color(.systemBackground))
                } else {
                    Text("Buy now")

                    Text(product.displayPrice)
                        .font(.headline)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color(.systemBackground).opacity(0.1), in: .capsule)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
            }
            .font(.title3)
            .fontWeight(.heavy)
            .foregroundStyle(Color(.systemBackground))
            .frame(maxWidth: .infinity, minHeight: 28)
            .padding()
        }
        .buttonStyle(.glassControl(.regular.tint(.primary), in: .rect(cornerRadius: CornerRadius.section)))
        .disabled(isPurchased || isPurchasing)
    }
}
