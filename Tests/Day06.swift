//
//  Day06.swift
//  AdventOfCode
//
//  Created by Liam on 12/12/2026.
//

import Testing

@testable import AdventOfCode

struct Day06Tests {
    // Smoke test data provided in the challenge question
    let testData = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    @Test func testPart1() {
        let challenge = Day06(data: testData)
        #expect(String(describing: challenge.part1()) == "6")
    }

    @Test func testPart2() {
        var challenge = Day06(data: testData)
        challenge.coordinateData = ([
            1: Point(x: 11, y: 20),
            2: Point(x: 10, y: 22),
            3: Point(x: 12, y: 20)
        ], 7)
        #expect(String(describing: challenge.part2()) == "12,22")
    }
}
