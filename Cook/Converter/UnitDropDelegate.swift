import SwiftUI

/// Moves the dragged unit to wherever it is held, before it is dropped.
///
/// The order is saved shortly after the last move, and again on drop, in case the drop is missed.
struct UnitDropDelegate: DropDelegate {
    /// The card this covers, or nil for the space around the cards, which only ends the drag.
    let target: Unit?
    @Binding var units: [Unit]
    @Binding var draggedUnit: Unit?
    let onMove: () -> Void
    let onDrop: () -> Void

    func dropEntered(info: DropInfo) {
        guard let draggedUnit, let target, draggedUnit != target,
              let source = units.firstIndex(of: draggedUnit),
              let destination = units.firstIndex(of: target) else { return }
        withAnimation(.unitMedium) {
            units.move(fromOffsets: [source], toOffset: destination > source ? destination + 1 : destination)
        }
        onMove()
    }

    func dropUpdated(info: DropInfo) -> DropProposal? {
        DropProposal(operation: .move)
    }

    func performDrop(info: DropInfo) -> Bool {
        draggedUnit = nil
        onDrop()
        return true
    }
}
