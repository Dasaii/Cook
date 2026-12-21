import SwiftUI

/// Marks features that need Cook Pro.
struct ProTag: View {
    var body: some View {
        Text("PRO")
            .font(.caption)
            .fontWeight(.heavy)
            .fontDesign(.rounded)
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .foregroundStyle(Color.secondary)
            .background(Color(.systemGroupedBackground), in: .rect(cornerRadius: CornerRadius.small))
    }
}
