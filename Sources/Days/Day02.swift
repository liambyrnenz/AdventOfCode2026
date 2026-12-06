//
//  Day02.swift
//  AdventOfCode
//
//  Created by Liam on 06/12/2026.
//

struct Day02: AdventDay {
    var data: String

    private let waypoints = Array<Character>("roygbv")
    
    /// Run a fixed program, iterating through and looping over the waypoints to find the next character in the program.
    private func runProgram() -> Int {
        var distance = 0
        var cursor = 0

        for character in data {
            var increment = 0
            repeat {
                cursor += 1
                increment += 1
                if cursor >= waypoints.count {
                    cursor = 0
                }
            } while waypoints[cursor] != character
            distance += increment
        }

        return distance
    }
    
    /// Run a program, selecting the furthest distance each time and dropping that character out. The execution of the
    /// program is therefore not guaranteed to be sequential.
    private func runRearrangedProgram() -> Int {
        var frequencies: [Character: Int] = [:]
        data.forEach { frequencies[$0, default: 0] += 1 }

        var distance = 0
        var character = waypoints.first!

        while frequencies.isEmpty == false {
            let (nextCharacter, increment) = furthestCharacter(from: character, in: frequencies)
            distance += increment
            character = nextCharacter
            
            frequencies[character]? -= 1
            if frequencies[character] == 0 {
                frequencies[character] = nil
            }
        }

        return distance
    }
    
    /// Find the furthest character from the given one that is able to be selected from the given frequencies dictionary,
    /// returning the character and the distance to it.
    private func furthestCharacter(from character: Character, in frequencies: [Character: Int]) -> (Character, Int) {
        var cursor = waypoints.firstIndex(of: character)!
        var decrement = 0
        repeat {
            if frequencies[waypoints[cursor]] != nil {
                break
            }
            cursor -= 1
            decrement += 1
            if cursor <= 0 {
                cursor = waypoints.count - 1
            }
        } while waypoints[cursor] != character
        return (waypoints[cursor], waypoints.count - decrement)
    }

    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        runProgram()
    }

    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        runRearrangedProgram()
    }
}
