/* Write a function that accepts an optional array of integers, and returns one of those integers randomly.
If the array is missing or empty, return a new random number in the range 1 through 100.
Write your function in a single line of code */

import Foundation

func arrayOfIntegers(number: [Int]) -> Int { 
    if let number = number {
        return Int.random(in: number)
    } else {
        return Int.random(in: 1...100)
    }
}

let num = arrayOfIntegers(number: 23)


