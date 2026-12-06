//
//  Day02.swift
//  AdventOfCode
//
//  Created by Liam on 06/12/2026.
//

import Testing

@testable import AdventOfCode

struct Day02Tests {
    @Test(arguments: [
        ("roygbv", 11),
        ("vbgyor", 30),
        ("vvvvvv", 35)
    ]) func testPart1(program: String, expectedDistance: Int) {
        let challenge = Day02(data: "\(program)")
        #expect(String(describing: challenge.part1()) == "\(expectedDistance)")
    }

    @Test(arguments: [
        ("rybryb", 32),
        ("vrvbvg", 33),
        ("groovyyoyo", 55),
        ("roygbvroygbvroygbv", 103)
    ]) func testPart2(program: String, expectedDistance: Int) {
        let challenge = Day02(data: "\(program)")
        #expect(String(describing: challenge.part2()) == "\(expectedDistance)")
    }
}
