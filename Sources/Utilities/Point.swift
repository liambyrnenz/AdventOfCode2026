//
//  Point.swift
//  AdventOfCode
//
//  Created by Liam on 13/12/2026.
//

struct Point: Hashable {
    let x, y: Int

    func applying(vector: Vector) -> Point {
        Point(x: x + vector.dx, y: y + vector.dy)
    }
}
