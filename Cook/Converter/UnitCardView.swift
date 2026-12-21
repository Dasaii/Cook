import SwiftUI

struct UnitCardView: View {
    let unit: Unit
    /// The converted value.
    let result: String?
    let isSelected: Bool
    let isGridView: Bool
    let palette: CategoryPalette

    var body: some View {
        Group {
            if isGridView {
                VStack(spacing: 0) {
                    UnitCardResult(result: result)
                    HStack {
                        Text(verbatim: unit.name)
                            .lineLimit(1)
                            .minimumScaleFactor(0.6)
                        if unit.hasFlag {
                            Text(verbatim: unit.flagEmoji)
                        }
                    }
                }
            } else {
                HStack {
                    VStack(alignment: .leading) {
                        HStack {
                            Text(verbatim: unit.symbol)
                            if unit.hasFlag {
                                Text(verbatim: unit.flagEmoji)
                            }
                        }
                        .font(.title)
                        .bold()

                        Text(verbatim: unit.name)
                            .font(.caption)
                            .lineLimit(1)
                            .minimumScaleFactor(0.6)
                    }
                    Spacer()
                    UnitCardResult(result: result)
                }
            }
        }
        .frame(maxWidth: .infinity, minHeight: 60)
        .padding(.horizontal)
        .padding(.vertical, 8)
        .foregroundStyle(isSelected ? palette.selectedLabel : palette.label)
        .background {
            // Tinted glass alone takes on too much of the colour behind it for the text to stand out.
            palette.selectedBackground
                .opacity(isSelected ? palette.selectedOpacity : 0)
                .clipShape(.rect(cornerRadius: CornerRadius.card))
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(result.map { Text(verbatim: "\($0) \(unit.name)") } ?? Text("\(unit.name), locked"))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    UnitCardView(
        unit: UnitCatalog.unit(for: .cups),
        result: "42",
        isSelected: false,
        isGridView: true,
        palette: CategoryPalette(theme: .bright, position: 0)
    )
    .padding()
    .background(Color.rainbow[0])
}
