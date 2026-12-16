import SwiftUI

struct UnitResultText: View {
    let result: String

    var body: some View {
        Text(verbatim: result)
            .font(.title)
            .bold()
            .lineLimit(1)
            .minimumScaleFactor(0.6)
    }
}
