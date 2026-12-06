//
//  Day01.swift
//  AdventOfCode
//
//  Created by Liam on 06/12/2026.
//

import Testing

@testable import AdventOfCode

struct Day01Tests {
    // Smoke test data provided in the challenge question
    let testData = """
    452
    657
    840
    594
    452
    594
    840
    628
    452
    657
    840
    628
    594
    113
    452
    594
    262
    840
    628
    194
    """

    @Test func testPart1() {
        let challenge = Day01(data: testData)
        #expect(String(describing: challenge.part1()) == "225529920")
    }

    @Test func testPart2() {
        let challenge = Day01(data: testData)
        #expect(String(describing: challenge.part2()) == "5743564")
    }
}
