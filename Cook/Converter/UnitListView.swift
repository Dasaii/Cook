import SwiftUI

/// The units, each showing the converted value. Tap one to type in that unit.
///
/// Press and hold one to start editing, like arranging apps on the Home Screen: the cards jiggle, show a
/// badge for removing them, and can be dragged straight into a new place. The list scrolls when a card is
/// carried near its top or bottom.
struct UnitListView: View {
    private static let coordinateSpace = "unitList"
    /// How long a card is held, when not editing, before editing starts.
    private static let cardSpacing = 20.0
    private static let holdToEdit = 0.4
    /// How long a card is held before it's picked up while editing: too short to notice, but long enough
    /// that a quick swipe still scrolls the list rather than grabbing a card.
    private static let holdToCarry = 0.1
    /// How near the top or bottom a carried card starts the list scrolling.
    private static let scrollEdge = 80.0
    /// The fastest the list scrolls while carrying, in points a frame.
    private static let maximumScrollSpeed = 16.0

    @Environment(UnitData.self) private var app
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    /// A working copy, so units can move under the finger before the order is saved.
    @State private var units: [Unit] = []
    @State private var drag: UnitDrag?
    @State private var layout = UnitLayout()
    @State private var scrollPosition = ScrollPosition()
    @State private var autoScrollTask: Task<Void, Never>?
    /// How many times each card has been tapped, so it can swell each time.
    @State private var taps: [UnitID: Int] = [:]

    var body: some View {
        @Bindable var app = app
        let isEditing = app.isEditingUnits

        ScrollView {
            LazyVGrid(columns: GridItem.unitCards(isGridView: app.isGridView, textSize: dynamicTypeSize), spacing: Self.cardSpacing) {
                ForEach(units) { unit in
                    card(for: unit, isEditing: isEditing)
                }
            }
            .animation(.unitMedium, value: units)
            .onGeometryChange(for: CGRect.self) { $0.frame(in: .named(Self.coordinateSpace)) } action: { frame in
                layout.gridFrame = frame
            }
            .padding()
        }
        .scrollPosition($scrollPosition)
        .onScrollGeometryChange(for: ScrollGeometry.self) { $0 } action: { _, geometry in
            layout.scrollGeometry = geometry
        }
        // A held card is carried, not scrolled: once the hold is recognized, the scroll view can't take the
        // touch. Disabling scrolling here would also stop scrolling while a card is carried to an edge.
        .coordinateSpace(.named(Self.coordinateSpace))
        .onGeometryChange(for: CGPoint.self) { $0.frame(in: .global).origin } action: { origin in
            layout.listOrigin = origin
        }
        .overlay(alignment: .topLeading) {
            if let drag {
                carriedCard(drag)
            }
        }
        .scrollIndicators(.hidden)
        .sheet(isPresented: $app.isShowingAddUnits) {
            AddUnitsView()
        }
        .onChange(of: app.category.units) { _, newUnits in
            units = newUnits
        }
        // The cards are added once the empty list has appeared, so each one animates in. Setting them
        // before the first frame made them all appear together.
        .task {
            try? await Task.sleep(for: .milliseconds(400))
            units = app.category.units
        }
    }

    // MARK: Cards

    private func card(for unit: Unit, isEditing: Bool) -> some View {
        CardSwell(isEditing: isEditing, order: units.firstIndex(of: unit) ?? 0, taps: taps[unit.id, default: 0]) { isFlat in
            cardFace(for: unit, isEditing: isEditing, isFlat: isFlat)
        }
            // The carried card is drawn above the list; its place here stays empty.
            .opacity(drag?.unit.id == unit.id ? 0 : 1)
            .accessibilityActions {
                if isEditing {
                    Button("Move earlier") { move(unit, by: -1) }
                    Button("Move later") { move(unit, by: 1) }
                }
            }
            .transition(.asymmetric(
                insertion: .scale.animation(.unitSpring.delay(appearanceDelay(for: unit))),
                removal: .opacity
            ))
    }

    /// - Parameter isFlat: Whether the card is drawn flat rather than in glass, which follows editing a moment
    ///   behind, at the top of the cards' swell.
    private func cardFace(for unit: Unit, isEditing: Bool, isFlat: Bool) -> some View {
        // While editing, no card shows as selected: tapping one doesn't select it, and the selection comes
        // back when editing stops. It goes with the glass, at the top of the swell.
        let isSelected = !isFlat && app.category.selected == unit.id
        return cardLabel(for: unit, isSelected: isSelected)
            .glassControl(cardGlass(isSelected: isSelected, isFlat: isFlat), in: .rect(cornerRadius: CornerRadius.card))
            // Glass can't turn as one solid piece, so while the cards jiggle a flat look-alike
            // stands in for it.
            .background {
                if isFlat {
                    FlatCardBackground(palette: app.palette, isSelected: false)
                }
            }
            .onGeometryChange(for: CGRect.self) { $0.frame(in: .named(Self.coordinateSpace)) } action: { frame in
                layout.cardFrames[unit.id] = frame
            }
            // Before the badge is added, so the badge takes its own taps.
            .gesture(CardPressGesture(
                minimumDuration: { [app] in app.isEditingUnits ? Self.holdToCarry : Self.holdToEdit }
            ) { press in
                pressChanged(press, on: unit)
            })
            .accessibilityAddTraits(.isButton)
            .accessibilityAction {
                if !app.isEditingUnits { app.select(unit) }
            }
            .overlay(alignment: .topLeading) {
                if isEditing && units.count > 1 {
                    RemoveUnitButton(unit: unit, palette: app.palette) { remove(unit) }
                        .offset(x: -17, y: -17)
                        .transition(.scale.combined(with: .opacity))
                }
            }
            // Only once the card is flat, and stopping as soon as editing does, so glass never turns.
            // Seeded by the unit rather than its place, so a card keeps its rhythm when it moves.
            .jiggle(isEditing && isFlat, seed: UnitID.allCases.firstIndex(of: unit.id) ?? 0)
    }

    private func cardLabel(for unit: Unit, isSelected: Bool) -> some View {
        let category = app.category
        return UnitCardView(
            unit: unit,
            result: UnitConverter.displayString(for: unit, in: category, ingredient: app.selectedIngredient),
            isSelected: isSelected,
            isGridView: app.isGridView,
            palette: app.palette
        )
    }

    /// None while flat: the cards' contents are drawn inside the glass, and turn unevenly with it.
    private func cardGlass(isSelected: Bool, isFlat: Bool) -> Glass? {
        if isFlat { return nil }
        return isSelected ? .regular.tint(app.palette.selectedTint) : .clear
    }

    /// The card under the finger, lifted slightly above the others.
    private func carriedCard(_ drag: UnitDrag) -> some View {
        cardLabel(for: drag.unit, isSelected: false)
            .background {
                FlatCardBackground(palette: app.palette, isSelected: false)
            }
            .frame(width: drag.size.width, height: drag.size.height)
            // The badge goes with the card, so nothing appears or disappears as it's picked up and dropped.
            .overlay(alignment: .topLeading) {
                if units.count > 1 {
                    RemoveUnitButton(unit: drag.unit, palette: app.palette) {}
                        .offset(x: -17, y: -17)
                }
            }
            .scaleEffect(drag.isDropping ? 1 : 1.06)
            .shadow(color: .black.opacity(drag.isDropping ? 0 : 0.2), radius: 16, y: 8)
            .position(drag.center)
            .allowsHitTesting(false)
    }

    /// Cards appear one after another.
    private func appearanceDelay(for unit: Unit) -> Double {
        Double(units.firstIndex(of: unit) ?? 0) * 0.05
    }

    // MARK: Carrying

    /// Tapping a card types in its unit, except while editing, as on the Home Screen. Holding one starts
    /// editing and picks it up; moving the finger then carries it.
    private func pressChanged(_ press: CardPress, on unit: Unit) {
        switch press {
        case .tapped:
            if !app.isEditingUnits {
                taps[unit.id, default: 0] += 1
                if let frame = layout.cardFrames[unit.id] {
                    app.colourOrigin = CGPoint(x: frame.midX + layout.listOrigin.x, y: frame.midY + layout.listOrigin.y)
                }
                app.select(unit)
            }
        case .held(let windowLocation):
            let location = listLocation(windowLocation)
            if app.isEditingUnits {
                app.playHaptic(.light)
            } else {
                app.setEditingUnits(true)
            }
            pickUp(unit.id, at: location)
        case .moved(let windowLocation):
            let location = listLocation(windowLocation)
            guard drag != nil else { return }
            drag?.location = location
            reorder(at: location)
        case .released:
            drop()
        }
    }

    private func listLocation(_ windowLocation: CGPoint) -> CGPoint {
        CGPoint(x: windowLocation.x - layout.listOrigin.x, y: windowLocation.y - layout.listOrigin.y)
    }

    private func pickUp(_ unitID: UnitID, at location: CGPoint) {
        guard let index = units.firstIndex(where: { $0.id == unitID }),
              let frame = layout.cardFrames[unitID] else { return }
        let unit = units[index]
        let grid = layout.gridFrame
        let slots = CardSlots(
            card: frame.offsetBy(dx: -grid.minX, dy: -grid.minY),
            index: index,
            count: units.count,
            gridWidth: grid.width,
            columnSpacing: GridItem.unitCardColumnSpacing,
            rowSpacing: Self.cardSpacing
        )
        drag = UnitDrag(
            unit: unit,
            location: location,
            grabOffset: CGSize(width: location.x - frame.minX, height: location.y - frame.minY),
            size: frame.size,
            slots: slots
        )
        autoScrollTask?.cancel()
        autoScrollTask = Task { await autoScroll() }
    }

    /// Moves the carried card into the place clearly under the finger.
    private func reorder(at location: CGPoint) {
        guard let drag,
              let destination = drag.slots.index(at: CGPoint(x: location.x - layout.gridFrame.minX, y: location.y - layout.gridFrame.minY)),
              let source = units.firstIndex(of: drag.unit),
              destination != source else { return }
        withAnimation(.smooth(duration: 0.3)) {
            units.move(fromOffsets: [source], toOffset: destination > source ? destination + 1 : destination)
        }
    }

    /// Settles the carried card into its place and saves the order.
    private func drop() {
        autoScrollTask?.cancel()
        guard let carried = drag, let index = units.firstIndex(of: carried.unit) else {
            drag = nil
            return
        }
        let frame = carried.slots.frame(at: index).offsetBy(dx: layout.gridFrame.minX, dy: layout.gridFrame.minY)

        withAnimation(.smooth(duration: 0.3)) {
            drag?.isDropping = true
            drag?.location = CGPoint(x: frame.minX + carried.grabOffset.width, y: frame.minY + carried.grabOffset.height)
        } completion: {
            // A card picked up while this one settled is left alone.
            if drag?.unit.id == carried.unit.id && drag?.isDropping == true {
                drag = nil
            }
        }

        if units != app.category.units {
            app.setUnits(units)
            app.playHaptic(.success)
        }
        Task { await app.advanceOnboarding(from: 0, to: 1, after: .seconds(1)) }
    }

    /// Scrolls while the carried card is near the top or bottom, faster the nearer it gets.
    private func autoScroll() async {
        while !Task.isCancelled {
            if let drag, !drag.isDropping, let geometry = layout.scrollGeometry {
                let top = geometry.contentInsets.top + Self.scrollEdge
                let bottom = geometry.containerSize.height - geometry.contentInsets.bottom - Self.scrollEdge
                let y = drag.location.y
                let speed = if y < top {
                    -min((top - y) / Self.scrollEdge, 1) * Self.maximumScrollSpeed
                } else if y > bottom {
                    min((y - bottom) / Self.scrollEdge, 1) * Self.maximumScrollSpeed
                } else {
                    0.0
                }

                if speed != 0 {
                    // Scroll positions are measured from the top of the content, not from the scroll view's
                    // offset, which starts at minus the top inset.
                    let current = geometry.contentOffset.y + geometry.contentInsets.top
                    let highest = max(0, geometry.contentSize.height + geometry.contentInsets.top
                        + geometry.contentInsets.bottom - geometry.containerSize.height)
                    let target = min(max(current + speed, 0), highest)
                    if target != current {
                        scrollPosition.scrollTo(y: target)
                        reorder(at: drag.location)
                    }
                }
            }
            try? await Task.sleep(for: .milliseconds(16))
        }
    }

    // MARK: Editing

    private func remove(_ unit: Unit) {
        app.playHaptic(.light)
        app.removeUnits([unit.id])
    }

    /// For VoiceOver, which can't carry a card.
    private func move(_ unit: Unit, by step: Int) {
        guard let index = units.firstIndex(of: unit) else { return }
        let destination = index + step
        guard units.indices.contains(destination) else { return }
        units.swapAt(index, destination)
        app.setUnits(units)
    }
}

#Preview {
    UnitListView()
        .background(Color.rainbow[1])
        .environment(UnitData())
}
