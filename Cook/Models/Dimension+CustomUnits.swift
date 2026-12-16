import Foundation

extension UnitVolume {
    static let imperialCups = UnitVolume(symbol: "cup", converter: UnitConverterLinear(coefficient: 0.284131))
}

extension UnitMass {
    /// One US stick of butter, 113.4 g.
    static let butterSticks = UnitMass(symbol: "sticks", converter: UnitConverterLinear(coefficient: 0.1134))
}
