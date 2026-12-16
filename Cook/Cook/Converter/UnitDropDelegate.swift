import SwiftUI

/// Moves the dragged unit to wherever it is held, before it is dropped.
struct UnitDropDelegate: DropDelegate {
    let target: Unit
    @Binding var units: [Unit]
    @Binding var draggedUnit: Unit?
    let onMove: () -> Void
    let onDrop: () -> Void

    func dropEntered(info: DropInfo) {
        guard let draggedUnit, draggedUnit != target,
              let source = units.firstIndex(of: draggedUnit),
              let destination = units.firstIndex(of: target) else { return }
        withAnimation(.unitMedium) {
            units.move(fromOffsets: [source], toOffset: destination > source ? destination + 1 : destination)
            onMove()
        }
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
