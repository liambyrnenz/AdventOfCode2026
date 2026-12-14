//
//  Day07.swift
//  AdventOfCode
//
//  Created by Liam on 14/12/2026.
//

import Testing

@testable import AdventOfCode

struct Day07Tests {
    // Smoke test data provided in the challenge question
    let testData = """
    A is at 10606,13707
    B is +17,-161 from A
    C is -91,+60 from D
    E is at 10379,13888
    G is +0,-0 from H
    SHOVEL is between F and C
    F is at 9960,13817
    D is between E and B
    """

    @Test func testPart1() {
        let challenge = Day07(data: testData)
        #expect(String(describing: challenge.part1()) == "10185,13797")
    }
}
