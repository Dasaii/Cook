import SwiftUI

struct KeyLabel: View {
    let key: Key

    var body: some View {
        switch key.icon {
        case .system(let name):
            Image(systemName: name)
                .font(.title2)
                .fontWeight(.heavy)
        case .asset(let resource):
            Image(resource)
                .resizable()
                .scaledToFit()
                .frame(height: 28)
                .frame(maxWidth: 36)
        case nil:
            Text(verbatim: key.action == .decimalPoint ? ConversionFormatter.decimalSeparator : key.label)
                .font(.title)
                .bold()
        }
    }
}
