//
//  Day04.swift
//  AdventOfCode
//
//  Created by Liam on 08/12/2026.
//

import Testing

@testable import AdventOfCode

struct Day04Tests {
    let testDataNoIllegibles = """
    rgbrgbrgbr
    rrrrrrrrrr
    rrrbbbggg
    rggggg
    """

    let testDataWithIllegibles = """
    rgbrgbrgbr
    ?ryv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """

    let testDataSingleBarcodeSplit = """
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """

    @Test func testPart1_noIllegibles() {
        let challenge = Day04(data: testDataNoIllegibles)
        #expect(String(describing: challenge.part1()) == "19")
    }

    @Test func testPart1_withIllegibles() {
        let challenge = Day04(data: testDataWithIllegibles)
        #expect(String(describing: challenge.part1()) == "17")
    }

    @Test func testPart2() {
        let challenge = Day04(data: testDataSingleBarcodeSplit)
        #expect(String(describing: challenge.part2()) == "16")
    }
}
