//
//  Day03.swift
//  AdventOfCode
//
//  Created by Liam on 06/12/2026.
//

import Testing

@testable import AdventOfCode

struct Day03Tests {

    struct NamedMap: CustomTestStringConvertible, Sendable {
        let name: String
        let map: String

        init(_ name: String, _ map: String) {
            self.name = name
            self.map = map
        }

        var testDescription: String { name }
    }

    // MARK: - Part 1

    // MARK: Maps

    static let oneSquare: [NamedMap] = [
        NamedMap("corners of the grid", """
            #...#
            .....
            .....
            .....
            #...#
            """),
        NamedMap("corners inset from the edges", """
            .#..#
            .....
            .....
            .#..#
            .....
            """),
        NamedMap("adjacent 2x2 block", """
            .....
            .....
            .##..
            .##..
            .....
            """),
        NamedMap("dense noise with one square", """
            #.###
            .##.#
            ##.##
            .#.#.
            .##.#
            """),
    ]

    static let twoSquares: [NamedMap] = [
        NamedMap("outer corners around inner block", """
            #..#
            .##.
            .##.
            #..#
            """),
        NamedMap("large and small squares sharing a corner", """
            #...#
            .....
            ..#.#
            .....
            #.#.#
            """),
        NamedMap("two equal squares, offset", """
            #...#..
            .......
            ..#...#
            .......
            #...#..
            .......
            ..#...#
            """),
        NamedMap("two separate blocks with stray points", """
            .##..
            .##.#
            .....
            #.##.
            ..##.
            """),
    ]

    static let fiveSquares: [NamedMap] = [
        NamedMap("3x3 lattice of points", """
            #.#.#
            .....
            #.#.#
            .....
            #.#.#
            """),
    ]

    static let thirtySquares: [NamedMap] = [
        NamedMap("fully filled 5x5", """
            #####
            #####
            #####
            #####
            #####
            """),
    ]

    // MARK: Tests

    @Test("Part 1 finds exactly 1 square", arguments: oneSquare)
    func testPart1_oneSquare(_ input: NamedMap) {
        expectPart1(input.map, equals: "1")
    }

    @Test("Part 1 finds exactly 2 squares", arguments: twoSquares)
    func testPart1_twoSquares(_ input: NamedMap) {
        expectPart1(input.map, equals: "2")
    }

    @Test("Part 1 finds exactly 5 squares", arguments: fiveSquares)
    func testPart1_fiveSquares(_ input: NamedMap) {
        expectPart1(input.map, equals: "5")
    }

    @Test("Part 1 finds exactly 30 squares", arguments: thirtySquares)
    func testPart1_thirtySquares(_ input: NamedMap) {
        expectPart1(input.map, equals: "30")
    }

    // MARK: - Part 2

    // MARK: Maps

    static let oneSquareWithRotations: [NamedMap] = [
        NamedMap("corners of the grid", """
            #...#
            .....
            .....
            .....
            #...#
            """),
        NamedMap("rotated clockwise by 1", """
            .#...
            ....#
            .....
            #....
            ...#.
            """),
        NamedMap("rotated clockwise by 2", """
            ..#..
            .....
            #...#
            .....
            ..#..
            """),
        NamedMap("rotated clockwise by 4", """
            ....#..
            .......
            #......
            .......
            ......#
            .......
            ..#....
            """),
    ]

    static let fiveSquaresWithRotations: [NamedMap] = [
        NamedMap("five squares with rotations", """
            #.###
            .##.#
            ##.##
            .#.#.
            .##.#
            """),
    ]

    static let sixSquaresWithRotations: [NamedMap] = [
        NamedMap("four small, one medium and one large - on grid", """
            #..#..#
            .......
            .......
            #..#..#
            .......
            .......
            #..#..#
            """),
        NamedMap("four small, one medium and one large - rotated", """
            ..#....
            ....#..
            .#....#
            ...#...
            #....#.
            ..#....
            ....#..
            """),
    ]

    static let oneHundredAndNinetySixSquaresWithRotations: [NamedMap] = [
        NamedMap("one hundred and ninety six squares", """
            #######
            #######
            #######
            #######
            #######
            #######
            #######
            """),
    ]

    // MARK: Tests

    @Test("Part 2 finds exactly 1 square with rotations", arguments: oneSquareWithRotations)
    func testPart2_oneSquare(_ input: NamedMap) {
        expectPart2(input.map, equals: "1")
    }

    @Test("Part 2 finds exactly 5 squares with rotations", arguments: fiveSquaresWithRotations)
    func testPart2_fiveSquares(_ input: NamedMap) {
        expectPart2(input.map, equals: "5")
    }

    @Test("Part 2 finds exactly 6 squares with rotations", arguments: sixSquaresWithRotations)
    func testPart2_sixSquares(_ input: NamedMap) {
        expectPart2(input.map, equals: "6")
    }

    @Test("Part 2 finds exactly 196 squares with rotations", arguments: oneHundredAndNinetySixSquaresWithRotations)
    func testPart2_oneHundredAndNinetySixSquares(_ input: NamedMap) {
        expectPart2(input.map, equals: "196")
    }

    // MARK: - Helpers

    private func expectPart1(
        _ map: String,
        equals expected: String,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        let challenge = Day03(data: map)
        #expect(String(describing: challenge.part1()) == expected, sourceLocation: sourceLocation)
    }

    private func expectPart2(
        _ map: String,
        equals expected: String,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        let challenge = Day03(data: map)
        #expect(String(describing: challenge.part2()) == expected, sourceLocation: sourceLocation)
    }
}
