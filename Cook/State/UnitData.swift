import SwiftUI

/// The app's converter state: its units, appearance settings and keypad state.
@MainActor @Observable
final class UnitData {
    private enum StorageKey {
        static let category = "category"
        static let theme = "theme"
        static let colorIndex = "colorIndex"
        static let viewStyle = "view"
        static let haptics = "haptics"
        static let onboardingStep = "onboardingStep"
    }

    @ObservationIgnored private let defaults: UserDefaults

    // MARK: Saved state

    /// The units, the selected one and the value being converted.
    private(set) var category: UnitCategory {
        didSet {
            guard category != oldValue else { return }
            save(category, forKey: StorageKey.category)
        }
    }

    var currentTheme: ThemeName {
        didSet { defaults.set(currentTheme.rawValue, forKey: StorageKey.theme) }
    }

    /// Which of the theme's colours the converter uses.
    var colorIndex: Int {
        didSet { defaults.set(colorIndex, forKey: StorageKey.colorIndex) }
    }

    var isGridView: Bool {
        didSet { defaults.set(isGridView ? "Grid" : "List", forKey: StorageKey.viewStyle) }
    }

    var hapticsEnabled: Bool {
        didSet { defaults.set(hapticsEnabled, forKey: StorageKey.haptics) }
    }

    var onboardingStep: Int {
        didSet { defaults.set(onboardingStep, forKey: StorageKey.onboardingStep) }
    }

    // MARK: Session state

    var isShowingSettings = false
    var isShowingIngredients = false
    var isShowingProSheet = false
    var isKeypadExpanded = true
    /// Whether the keypad has slid across to reveal its operator column.
    var isShowingOperators = false
    var selectedInput = InputField.primary
    var selectedIngredientIndex = 0
    /// Change this through `perform(_:)` so the input text stays in step.
    var calculator = Calculator()
    /// Change this through `playHaptic(_:)`.
    var hapticTrigger: HapticTrigger?

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults

        category = Self.load(UnitCategory.self, forKey: StorageKey.category, from: defaults) ?? .default
        currentTheme = defaults.string(forKey: StorageKey.theme).flatMap(ThemeName.init) ?? .bright
        colorIndex = defaults.object(forKey: StorageKey.colorIndex) as? Int ?? Color.defaultRainbowIndex
        isGridView = defaults.string(forKey: StorageKey.viewStyle) != "List"
        hapticsEnabled = defaults.object(forKey: StorageKey.haptics) as? Bool ?? true
        onboardingStep = defaults.integer(forKey: StorageKey.onboardingStep)
        selectedInput = category.selectedUnit.isMultiUnit ? .secondary : .primary
    }

    // MARK: Derived state

    /// The text of the input field the keypad edits.
    var activeInput: String {
        get {
            switch selectedInput {
            case .primary: category.input
            case .secondary: category.secondaryInput
            }
        }
        set {
            switch selectedInput {
            case .primary: category.input = newValue
            case .secondary: category.secondaryInput = newValue
            }
        }
    }

    var reduceHaptics: Bool {
        get { !hapticsEnabled }
        set { hapticsEnabled = !newValue }
    }

    var selectedIngredient: Ingredient {
        Ingredient.all[selectedIngredientIndex]
    }

    var theme: Theme {
        .named(currentTheme)
    }

    var palette: CategoryPalette {
        CategoryPalette(theme: theme, position: colorIndex)
    }

    // MARK: Units

    func addUnit(_ unit: Unit) {
        category.units.append(unit)
    }

    func removeUnits(_ ids: Set<UnitID>) {
        let remaining = category.units.filter { !ids.contains($0.id) }
        guard !remaining.isEmpty else { return }

        category.units = remaining
        if !remaining.contains(where: { $0.id == category.selected }) {
            category.selected = remaining[0].id
            selectedInput = category.selectedUnit.isMultiUnit ? .secondary : .primary
        }
    }

    func moveUnits(from source: IndexSet, to destination: Int) {
        category.units.move(fromOffsets: source, toOffset: destination)
    }

    func setUnits(_ units: [Unit]) {
        category.units = units
    }

    /// Clears the typed value.
    func clearInput() {
        category.input = "0"
        category.secondaryInput = "0"
    }

    /// Makes a unit the one being typed in, carrying its current result over as the new input.
    func select(_ unit: Unit) {
        setKeypadExpanded(true)

        guard category.selected != unit.id else { return }

        let source = UnitConverter.sourceMeasurement(for: unit, in: category, ingredient: selectedIngredient)
        if let split = UnitConverter.split(source, into: unit) {
            category.secondaryInput = ConversionFormatter.inputString(for: split.major)
            category.input = ConversionFormatter.inputString(for: split.minor)
            selectedInput = .secondary
        } else {
            category.input = ConversionFormatter.inputString(for: UnitConverter.convert(source, to: unit.unit))
            selectedInput = .primary
        }

        category.selected = unit.id
        calculator.reset()
        playHaptic(.light)
    }

    // MARK: Storage

    private func save(_ value: some Encodable, forKey key: String) {
        guard let data = try? JSONEncoder().encode(value) else { return }
        defaults.set(data, forKey: key)
    }

    private static func load<Value: Decodable>(_ type: Value.Type, forKey key: String, from defaults: UserDefaults) -> Value? {
        defaults.data(forKey: key).flatMap { try? JSONDecoder().decode(type, from: $0) }
    }
}
