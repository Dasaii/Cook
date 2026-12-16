import SwiftUI

/// A card's converted value.
struct UnitCardResult: View {
    let result: String?

    var body: some View {
        if let result {
            UnitResultText(result: result)
        } else {
            // Sized by the hidden digit, so locked cards are as tall as the others.
            UnitResultText(result: "0")
                .hidden()
                .frame(minWidth: 44)
                .overlay {
                    Image(systemName: "lock.fill")
                        .font(.title2)
                }
        }
    }
}
