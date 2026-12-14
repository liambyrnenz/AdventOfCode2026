//
//  Day07.swift
//  AdventOfCode
//
//  Created by Liam on 14/12/2026.
//

import Collections

struct Day07: AdventDay {
    struct Location: Hashable {
        typealias ID = String

        enum Position: Hashable {
            case point(Point)
            case relative(Vector, ID)
            case between(ID, ID)
        }

        let id: ID
        let position: Position

        var point: Point? {
            guard case .point(let point) = position else {
                return nil
            }
            return point
        }
    }

    var data: String

    var instructions: [String] {
        data.split(separator: "\n").compactMap { String($0) }
    }

    // MARK: Parsing

    private func location(from instruction: String) -> Location {
        let tokens = instruction.split(separator: " ")
        let id = String(tokens[0])
        let position = position(tokens.dropFirst(2).map(String.init))
        return Location(id: id, position: position)
    }

    private func position(_ tokens: [String]) -> Location.Position {
        switch tokens[0] {
        case "at":
            let coordinates = tokens[1].split(separator: ",")
            return .point(Point(x: Int(coordinates[0])!, y: Int(coordinates[1])!))
        case "between":
            return .between(String(tokens[1]), String(tokens[3]))
        default:
            let vector = tokens[0].split(separator: ",")
            return .relative(Vector(dx: Int(vector[0])!, dy: Int(vector[1])!), String(tokens[2]))
        }
    }

    // MARK: Target point finding

    private func targetPoint(_ target: Location.ID) -> Point? {
        let rawLocations = Set<Location>(instructions.map(location(from:)))
        var knownLocations: Set<Location> = [] // should only contain ones with "point" positions

        let targetLocation = rawLocations.first(withID: target)!
        var locationsStack = [targetLocation]

        func resolveKnownLocation(id: Location.ID, currentLocation: Location) -> Location? {
            if let known = knownLocations.first(withID: id) {
                return known
            }
            if let rawLocation = rawLocations.first(withID: id) {
                locationsStack.append(currentLocation)
                locationsStack.append(rawLocation)
            }
            return nil
        }

        while locationsStack.isEmpty == false {
            let location = locationsStack.removeLast()
            switch location.position {
            case .point:
                knownLocations.insert(location)
            case .relative(let vector, let id):
                guard let other = resolveKnownLocation(id: id, currentLocation: location) else {
                    continue
                }
                knownLocations.insert(
                    Location(id: location.id, position: .point(other.point!.applying(vector: vector)))
                )
            case .between(let firstID, let secondID):
                guard
                    let firstKnown = resolveKnownLocation(id: firstID, currentLocation: location),
                    let secondKnown = resolveKnownLocation(id: secondID, currentLocation: location) else {
                    continue
                }

                let vector = Vector(
                    dx: (firstKnown.point!.x - secondKnown.point!.x) / 2,
                    dy: (firstKnown.point!.y - secondKnown.point!.y) / 2,
                )
                knownLocations.insert(
                    Location(id: location.id, position: .point(secondKnown.point!.applying(vector: vector)))
                )
            }
        }

        return knownLocations.first(withID: target)?.point
    }

    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        guard let shovelPoint = targetPoint("SHOVEL") else {
            return "unknown"
        }
        return "\(shovelPoint.x),\(shovelPoint.y)"
    }

    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        guard let xPoint = targetPoint("X") else {
            return "unknown"
        }
        return "\(xPoint.x),\(xPoint.y)"
    }
}

private extension Set where Element == Day07.Location {

    func first(withID id: Day07.Location.ID) -> Element? {
        first(where: { $0.id == id })
    }

}
