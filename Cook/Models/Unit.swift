import Foundation

/// A unit the user can convert to or from, optionally combining two units (such as feet and inches).
struct Unit: Identifiable, Codable {
    private enum CodingKeys: CodingKey {
        case id
    }

    let id: UnitID
    /// The unit itself, or the smaller part of a combined unit.
    let unit: Dimension
    /// The larger part of a combined unit, such as feet in "feet and inches".
    let secondaryUnit: Dimension?
    let kind: UnitKind
    let flagEmoji: String
    let name: String

    init(
        id: UnitID,
        unit: Dimension,
        secondaryUnit: Dimension? = nil,
        kind: UnitKind,
        flagEmoji: String = "",
        name: String? = nil
    ) {
        self.id = id
        self.unit = unit
        self.secondaryUnit = secondaryUnit
        self.kind = kind
        self.flagEmoji = flagEmoji
        self.name = name ?? Self.formattedName(unit: unit, secondaryUnit: secondaryUnit)
    }

    /// Only the identifier is stored; everything else comes from `UnitCatalog`.
    /// Older saves also contain archived unit data, which is ignored.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self = UnitCatalog.unit(for: try container.decode(UnitID.self, forKey: .id))
    }

    var hasFlag: Bool { !flagEmoji.isEmpty }
    var isMultiUnit: Bool { secondaryUnit != nil }
    var symbol: String { secondaryUnit?.symbol ?? unit.symbol }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
    }

    private static func formattedName(unit: Dimension, secondaryUnit: Dimension?) -> String {
        let formatter = MeasurementFormatter()
        formatter.unitStyle = .long
        guard let secondaryUnit else { return formatter.string(from: unit) }
        return String(localized: "\(formatter.string(from: secondaryUnit)) and \(formatter.string(from: unit))", comment: "A combined unit, such as 'pounds and ounces'. The first value is the larger unit.")
    }
}

extension Unit: Hashable {
    static func == (lhs: Unit, rhs: Unit) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
