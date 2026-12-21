import SwiftUI

/// A five-pointed star with rounded points. Glass needs a shape to fill, which a symbol can't give it.
nonisolated struct StarShape: Shape {
    func path(in rect: CGRect) -> Path {
        let outerRadius = min(rect.width, rect.height) / 2
        let innerRadius = outerRadius * 0.5
        let center = CGPoint(x: rect.midX, y: rect.midY)

        // Points alternate between the tips and the notches, starting at the top.
        let points = (0..<10).map { index in
            let radius = index.isMultiple(of: 2) ? outerRadius : innerRadius
            let angle = Double(index) * .pi / 5 - .pi / 2
            return CGPoint(x: center.x + radius * cos(angle), y: center.y + radius * sin(angle))
        }

        return Path { path in
            // Start midway along an edge, so every corner is rounded the same way.
            path.move(to: CGPoint(x: (points[9].x + points[0].x) / 2, y: (points[9].y + points[0].y) / 2))
            for index in points.indices {
                path.addArc(
                    tangent1End: points[index],
                    tangent2End: points[(index + 1) % points.count],
                    radius: outerRadius * (index.isMultiple(of: 2) ? 0.1 : 0.05)
                )
            }
            path.closeSubpath()
        }
    }
}
