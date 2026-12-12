//
//  Day06.swift
//  AdventOfCode
//
//  Created by Liam on 12/12/2026.
//

import Collections

struct Day06: AdventDay {
    private typealias Graph = [Int: Set<Int>]
    typealias Coordinates = [Int: Point]

    var data: String

    static let defaultFixedCoordinates: Coordinates = [
        1: Point(x: 47, y: 30),
        2: Point(x: 29, y: 59),
        3: Point(x: 56, y: 35)
    ]
    var coordinateData: (coordinates: Coordinates, target: Int) = (Self.defaultFixedCoordinates, 2026)

    init(data: String) {
        self.data = data
    }

    private func graph() -> Graph {
        var graph = Graph()
        for line in data.split(separator: "\n") {
            let parts = line.split(separator: "-")
            guard parts.count == 2, let source = Int(parts[0]) else { continue }
            for target in parts[1].split(separator: ",").compactMap({ Int($0) }) {
                graph[source, default: []].insert(target)
                graph[target, default: []].insert(source)
            }
        }
        return graph
    }

    private func shortestDistances(from source: Int, graph: Graph) -> [Int: Int] {
        var distances: [Int: Int] = [source: 0]
        var queue = Deque([source])
        while let node = queue.popFirst() {
            for neighbour in graph[node, default: []] where distances[neighbour] == nil {
                distances[neighbour] = distances[node]! + 1
                queue.append(neighbour)
            }
        }
        return distances
    }

    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        let graph = graph()
        var result: Int?
        var shortestSum: Int = .max

        for source in graph.keys {
            let distances = shortestDistances(from: source, graph: graph)
            let distanceSum = distances.values.reduce(0, +)
            if distanceSum < shortestSum {
                shortestSum = distanceSum
                result = source
            }
        }

        return result ?? 0
    }

    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        let graph = graph()

        let distancesFromTarget = shortestDistances(from: coordinateData.target, graph: graph)

        var potentialPoints: Set<Point>?
        for (id, coordinates) in coordinateData.coordinates {
            guard let distance = distancesFromTarget[id] else { continue }
            var currentPoints: Set<Point> = []
            for i in 0...distance {
                let dx = i, dy = distance - i
                currentPoints.insert(coordinates.applying(vector: Vector(dx: dx, dy: dy))) // right or down
                currentPoints.insert(coordinates.applying(vector: Vector(dx: -dx, dy: dy))) // left or down
                currentPoints.insert(coordinates.applying(vector: Vector(dx: -dx, dy: -dy))) // left or up
                currentPoints.insert(coordinates.applying(vector: Vector(dx: dx, dy: -dy))) // right or up
            }
            potentialPoints = potentialPoints?.intersection(currentPoints) ?? currentPoints
        }

        guard let points = potentialPoints, points.count == 1, let point = points.first else {
            return "unknown"
        }
        return "\(point.x),\(point.y)"
    }
}
