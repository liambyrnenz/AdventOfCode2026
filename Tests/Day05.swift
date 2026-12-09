//
//  Day05.swift
//  AdventOfCode
//
//  Created by Liam on 09/12/2026.
//

import Testing

@testable import AdventOfCode

struct Day05Tests {
    // Smoke test data provided in the challenge question
    let testData = "[9] [*9] [/2] [1->9] [oct] [bksp]"

    @Test func testPart1() {
        let challenge = Day05(data: testData)
        #expect(String(describing: challenge.part1()) == "4268")
    }

    @Test func testPart2() {
        let challenge = Day05(data: testData)
        #expect(String(describing: challenge.part2()) == "35332647")
    }
}
