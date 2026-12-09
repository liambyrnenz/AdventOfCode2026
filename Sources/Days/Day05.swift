//
//  Day05.swift
//  AdventOfCode
//
//  Created by Liam on 08/12/2026.
//

struct Day05: AdventDay {
    struct Button: CustomDebugStringConvertible {
        enum Kind: Equatable {
            case add(Int)
            case multiply(Int)
            case divide(Int)
            case convert(Int, Int)
            case octal
            case backspace

            init?(string: String) {
                var captures: [Int] {
                    string.matches(of: /\d+/).compactMap({ Int($0.0) })
                }
                switch string {
                case /\[\d+\]/:
                    self = .add(captures[0])
                case /\[\*\d+\]/:
                    self = .multiply(captures[0])
                case /\[\/\d+\]/:
                    self = .divide(captures[0])
                case /\[\d+->\d+\]/:
                    self = .convert(captures[0], captures[1])
                case /\[oct]/:
                    self = .octal
                case /\[bksp]/:
                    self = .backspace
                default:
                    return nil
                }
            }
        }

        let kind: Kind
        private let original: String

        var debugDescription: String { original }

        init?(string: String) {
            guard let kind = Kind(string: string) else {
                return nil
            }
            self.kind = kind
            self.original = string
        }
    }

    var data: String

    var buttons: [Button] {
        data.split(separator: " ").compactMap { Button(string: String($0)) }
    }

    private func number(from button: Button, startingAt start: Int = 0) -> Int {
        var result = start
        switch button.kind {
        case .add(let value):
            if result == 0 {
                result = value
            } else {
                result = result * 10 + value
            }
        case .multiply(let value):
            result *= value
        case .divide(let value):
            result /= value
        case .convert(let before, let after):
            result = Int(String(result).replacing("\(before)", with: "\(after)")) ?? result
        case .octal:
            result = Int(String(result, radix: 8)) ?? result
        case .backspace:
            result = if result < 10 { 0 } else { result / 10 }
        }
        return result
    }

    /// All distinct numbers reachable from 0, pressing each button on each new number only once.
    /// Doing it this way over generating all possible sequences shortcuts recalculating the same numbers
    /// and only proceeds on the unique results.
    private func numbers(maxPresses: Int = .max, limit: Int = .max) -> Set<Int> {
        let possibleButtons = buttons
        var numbers: Set<Int> = [0]
        var newNumbers: Set<Int> = [0]
        var presses = 0

        while !newNumbers.isEmpty && presses < maxPresses {
            var next: Set<Int> = []
            for start in newNumbers {
                for button in possibleButtons {
                    let result = number(from: button, startingAt: start)
                    if result < limit, numbers.insert(result).inserted {
                        next.insert(result)
                    }
                }
            }
            newNumbers = next
            presses += 1
        }
        return numbers
    }

    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        numbers(maxPresses: 3).reduce(0, +)
    }

    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        numbers(limit: 10_000).reduce(0, +)
    }
}

private extension Regex {
    static func ~= (pattern: Regex, value: String) -> Bool {
        value.wholeMatch(of: pattern) != nil
    }
}
