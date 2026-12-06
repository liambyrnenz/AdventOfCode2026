//
//  Day01.swift
//  AdventOfCode
//
//  Created by Liam on 06/12/2026.
//

struct Day01: AdventDay {
    var data: String

    var identifiers: [Int] {
        data.split(separator: "\n").compactMap { Int($0) }
    }

    private typealias IdentifierSort = (Dictionary<Int, Int>.Element, Dictionary<Int, Int>.Element) -> Bool

    /// Get the answer to this day's puzzle, which is either the top 3 most or least common identifiers in the data multiplied together.
    /// - Parameter sort: the closure deciding how to sort the identifiers before getting the top elements
    private func answer(sort: IdentifierSort) -> Int {
        var counts: [Int: Int] = [:]
        identifiers.forEach { counts[$0, default: 0] += 1 }
        let top = counts.max(count: 3, sortedBy: sort)
        return top.map(\.key).reduce(1, *)
    }

    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        answer {
            $0.value < $1.value
        }
    }

    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        answer {
            $0.value > $1.value
        }
    }
}
