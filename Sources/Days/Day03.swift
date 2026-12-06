//
//  Day03.swift
//  AdventOfCode
//
//  Created by Liam on 06/12/2026.
//

struct Day03: AdventDay {
    struct Map {
        private let data: [[MapElement]]

        var count: Int {
            data.count
        }

        init(data: [[Day03.MapElement]]) {
            self.data = data
        }

        func get(x: Int, y: Int) -> MapElement {
            data[y][x]
        }
    }
    enum MapElement: Character {
        case ground = "."
        case tree = "#"
    }

    var data: String

    private func dataToMap() -> Map {
        var elements: [[MapElement]] = []
        let lines = data.split(separator: "\n").compactMap { String($0) }
        for line in lines {
            var row: [MapElement] = []
            for character in line {
                MapElement(rawValue: character).map { row.append($0) }
            }
            elements.append(row)
        }
        return Map(data: elements)
    }

    private func checkTrees(topLeft: (x: Int, y: Int), map: Map) -> Int {
        var count = 0

        let limit = map.count - max(topLeft.x, topLeft.y)
        for i in 1..<limit {
            // Check all other corners to assess potential squares
            if map.get(x: topLeft.x + i, y: topLeft.y) == .tree &&
                map.get(x: topLeft.x, y: topLeft.y + i) == .tree &&
                map.get(x: topLeft.x + i, y: topLeft.y + i) == .tree {
                count += 1
            }
        }
        return count
    }

    private func checkTreesWithRotations(topLeft: (x: Int, y: Int), map: Map) -> Int {
        var count = 0

        let limit = map.count - max(topLeft.x, topLeft.y)
        for size in 1..<limit {
            // Size represents the bounding box to scan, offset slides the square around evenly.
            // Offset 0 is the axis-aligned square; offset == size would repeat it.
            for offset in 0..<size {
                if map.get(x: topLeft.x + offset, y: topLeft.y) == .tree &&
                    map.get(x: topLeft.x + size, y: topLeft.y + offset) == .tree &&
                    map.get(x: topLeft.x + size - offset, y: topLeft.y + size) == .tree &&
                    map.get(x: topLeft.x, y: topLeft.y + size - offset) == .tree {
                    count += 1
                }
            }
        }
        return count
    }

    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        let map = dataToMap()
        var treeCount = 0

        for x in 0..<map.count {
            for y in 0..<map.count {
                if map.get(x: x, y: y) == .tree {
                    treeCount += checkTrees(topLeft: (x, y), map: map)
                }
            }
        }

        return treeCount
    }

    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        let map = dataToMap()
        var treeCount = 0

        for x in 0..<map.count {
            for y in 0..<map.count {
                treeCount += checkTreesWithRotations(topLeft: (x, y), map: map)
            }
        }

        return treeCount
    }
}
