//
//  Day04.swift
//  AdventOfCode
//
//  Created by Liam on 08/12/2026.
//

struct Day04: AdventDay {
    var data: String

    private func answer(barcodes: [String]) -> Int {
        var count = 0

        for barcode in barcodes {
            let characters = Array(barcode)
            // A segment the length of the whole barcode is always valid, so this always finds a size.
            let size = (1...characters.count).first { isValidSegment(characters, size: $0) }!
            count += size
        }

        return count
    }

    /// Whether the barcode can be a repeating segment of `size` characters, treating "?" as unknown.
    /// Each column (positions `column`, `column + size`, ...) must contain at most one distinct known character.
    private func isValidSegment(_ characters: [Character], size: Int) -> Bool {
        for column in 0..<size {
            var known: Character?
            for index in stride(from: column, to: characters.count, by: size) {
                let character = characters[index]
                if character == "?" { continue }
                if let known, known != character { return false }
                known = character
            }
        }
        return true
    }

    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        answer(barcodes: data.split(separator: "\n").compactMap { String($0) })
    }

    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        answer(barcodes: [data.filter({ $0 != "\n" })])
    }
}
